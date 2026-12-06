# ECON 5021 replication: LLM labor market signals
#
# Reproduces the proposal's Online Appendix Table A1 and Table 1 columns 1-6.
# The script rebuilds the Experiment 1 analysis data from the included author
# files, reports summary statistics, estimates the six OLS models, and compares
# results with the published tables.
#
# Run from any directory with:
#   Rscript ECON5021_Replication.R
#
# By default, the script looks for the adjacent llm-labor-signals-replication
# folder and writes results there. Set REPLICATION_ROOT to point to that folder
# when it is stored elsewhere. Set REPLICATION_OUTPUT_DIR to redirect outputs.
# Required R packages: haven, dplyr, fixest, readxl.

suppressPackageStartupMessages({
  library(haven)
  library(dplyr)
  library(fixest)
  library(readxl)
})

script_arg <- grep("^--file=", commandArgs(trailingOnly = FALSE), value = TRUE)
script_dir <- if (length(script_arg)) {
  dirname(normalizePath(sub("^--file=", "", script_arg[[1]])))
} else {
  normalizePath(getwd())
}

find_replication_root <- function() {
  configured <- Sys.getenv("REPLICATION_ROOT", unset = "")
  candidates <- c(configured,
                  file.path(script_dir, "llm-labor-signals-replication"),
                  script_dir)
  for (candidate in candidates[nzchar(candidates)]) {
    if (file.exists(file.path(candidate, "original_package", "Data",
                              "Experiment_1", "1_Raw", "evaluations.dta"))) {
      return(normalizePath(candidate))
    }
  }
  stop("Cannot find original_package/Data/Experiment_1/1_Raw/evaluations.dta. ",
       "Set REPLICATION_ROOT to the llm-labor-signals-replication folder.")
}

root <- find_replication_root()
original <- file.path(root, "original_package")
raw_data <- file.path(original, "Data", "Experiment_1")
output_root <- Sys.getenv("REPLICATION_OUTPUT_DIR", unset = file.path(root, "outputs"))
tables_dir <- file.path(output_root, "tables")
checks_dir <- file.path(output_root, "checks")
dir.create(tables_dir, recursive = TRUE, showWarnings = FALSE)
dir.create(checks_dir, recursive = TRUE, showWarnings = FALSE)

stata_encode <- function(x) {
  x[x == ""] <- NA
  match(x, sort(unique(x[!is.na(x)]), method = "radix"))
}
format3 <- function(x) formatC(round(x, 3) + 0, format = "f", digits = 3)

compare_cells <- function(cells, digits = 3) {
  cells$replicated_rounded <- round(cells$replicated, digits)
  cells$abs_diff <- abs(cells$replicated_rounded - cells$published)
  cells$match <- cells$abs_diff < 10^(-digits) / 2
  cells
}

write_comparison <- function(cells, filename) {
  utils::write.csv(cells, file.path(checks_dir, filename), row.names = FALSE)
  passed <- sum(cells$match)
  cat(sprintf("Published table comparison: %d/%d cells match at printed precision.\n",
              passed, nrow(cells)))
  if (passed != nrow(cells)) {
    print(cells[!cells$match, ])
    stop("Replication comparison failed for ", filename)
  }
  invisible(cells)
}

# 1. Rebuild applicant-recruiter data from the authors' raw files.
evaluations <- zap_labels(read_dta(file.path(raw_data, "1_Raw", "evaluations.dta")))
personal_info <- zap_labels(read_dta(file.path(raw_data, "1_Raw", "personal_info_dataset.dta")))
stopifnot(!anyDuplicated(personal_info$IDNumber))

analysis <- inner_join(evaluations, personal_info, by = "IDNumber",
                       relationship = "many-to-one")
cat(sprintf("Joined %d evaluations to %d applicants: %d observations, %d applicants.\n",
            nrow(evaluations), nrow(personal_info), nrow(analysis),
            n_distinct(analysis$IDNumber)))

# These applicants requested reassignment to Ziggo, as in the source do-file.
analysis$firm[analysis$IDNumber %in% c("MA31", "NM08")] <- "Ziggo"
analysis <- analysis |>
  mutate(
    gender = stata_encode(Gender),
    school = stata_encode(School),
    msc = stata_encode(BSc_MSc),
    firm_num = stata_encode(firm),
    dutch = as.numeric(Dutch %in% "Yes"),
    eng = suppressWarnings(as.numeric(EnglishLevel)),
    Econ_Business = as.numeric(
      School %in% "Tilburg School of Economics and Management (TiSEM)" |
        University %in% "UU"),
    TiU = as.numeric(University %in% "TiU")
  ) |>
  rename(
    Layout_CL = CLLayout, Intro_CL = CLIntro, Experience_CL = CLExperience,
    Motivation_CL = CLMotivation, Closing_CL = CLClosing,
    Layout_CV = CVLayout, Education_CV = CVEducation,
    Experience_CV = CVExperience, ExtraCurr_CV = CVExtraCurr,
    Likelihood_Interview = Scale15LikelihoodtoIntervi
  ) |>
  mutate(
    Female = as.numeric(gender == 1),
    GPA = ifelse(!is.na(GPA) & GPA == 0, 7.5, GPA),
    Likelihood_Interview = ifelse(!is.na(Likelihood_Interview) &
                                    Likelihood_Interview == 3.5,
                                  4, Likelihood_Interview),
    highchance = as.numeric(is.na(Likelihood_Interview) |
                              Likelihood_Interview > 3)
  )

standardized_scores <- c("CLTotal", "Layout_CL", "Intro_CL", "Experience_CL",
                         "Motivation_CL", "Closing_CL", "CVTotal", "Layout_CV",
                         "Education_CV", "Experience_CV", "ExtraCurr_CV")
for (variable in standardized_scores) {
  control_values <- analysis[[variable]][analysis$treatment == 0]
  analysis[[paste0(variable, "_std")]] <-
    (analysis[[variable]] - mean(control_values, na.rm = TRUE)) /
    sd(control_values, na.rm = TRUE)
}

analysis <- analysis |>
  select(-any_of(c("Session", "Gender", "Dutch", "School", "BSc_MSc",
                   "Q8_TiSEM_BSC_1", "Q8_TLS_BSC_1", "Q8_TSBS_BSC_1",
                   "Q8_TSHD_BSC_1", "Q8_TSC_BSC_1", "Year",
                   "Q10_TiSEM_MSC_1", "Q10_TLS_MSC_1", "Q10_TSBS_MSC_1",
                   "Q10_TSHD_MSC_1", "Q10_TSC_MSC_1", "Q10_UU_Course",
                   "EnglishLevel"))) |>
  arrange(IDNumber, recruiter_num)

authors_data <- zap_labels(read_dta(file.path(raw_data, "2_Final",
                                                "FinalData_forAnalysis.dta"))) |>
  arrange(IDNumber, recruiter_num)
stopifnot(nrow(authors_data) == nrow(analysis),
          identical(authors_data$IDNumber, analysis$IDNumber))
common_variables <- intersect(names(authors_data), names(analysis))
rebuild_check <- do.call(rbind, lapply(common_variables, function(variable) {
  rebuilt <- analysis[[variable]]
  authors <- authors_data[[variable]]
  if (is.numeric(rebuilt) && is.numeric(authors)) {
    difference <- max(abs(rebuilt - authors), na.rm = TRUE)
    matched <- identical(is.na(rebuilt), is.na(authors)) && difference < 1e-5
  } else {
    difference <- NA_real_
    matched <- identical(as.character(rebuilt), as.character(authors))
  }
  data.frame(variable = variable, max_abs_diff = difference,
             identical_missing = identical(is.na(rebuilt), is.na(authors)),
             match = matched)
}))
utils::write.csv(rebuild_check,
                 file.path(checks_dir, "experiment1_rebuild_vs_authors.csv"),
                 row.names = FALSE)
cat(sprintf("Rebuilt data agree on %d/%d shared variables with author final data.\n",
            sum(rebuild_check$match), nrow(rebuild_check)))
if (!all(rebuild_check$match)) {
  print(rebuild_check[!rebuild_check$match, ])
  stop("Rebuilt analysis data differ from the authors' final dataset.")
}

# 2. Summary statistics and Online Appendix Table A1 balance tests.
summary_variables <- c("dutch", "GPA", "eng", "msc", "Age", "Econ_Business",
                       "TiU", "Female")
summary_labels <- c(dutch = "Dutch", GPA = "GPA", eng = "English level (1-7)",
                    msc = "MSc student", Age = "Age",
                    Econ_Business = "Economics/Business degree", TiU = "Tilburg University",
                    Female = "Female")
applicants <- analysis |>
  group_by(IDNumber) |>
  summarise(across(all_of(c("treatment", summary_variables)), mean),
            .groups = "drop") |>
  mutate(msc = msc - 1)
cat(sprintf("Applicant summary sample: N=%d (control=%d, ChatGPT=%d).\n",
            nrow(applicants), sum(applicants$treatment == 0),
            sum(applicants$treatment == 1)))

balance <- do.call(rbind, lapply(summary_variables, function(variable) {
  value <- applicants[[variable]]
  treatment <- applicants$treatment
  keep <- !is.na(value)
  fit <- summary(lm(value[keep] ~ treatment[keep]))
  coefficient <- fit$coefficients
  data.frame(
    variable = variable, label = summary_labels[[variable]],
    n_control = sum(keep & treatment == 0),
    mean_control = mean(value[keep & treatment == 0]),
    sd_control = sd(value[keep & treatment == 0]),
    n_chatgpt = sum(keep & treatment == 1),
    mean_chatgpt = mean(value[keep & treatment == 1]),
    sd_chatgpt = sd(value[keep & treatment == 1]),
    n_total = sum(keep), difference = coefficient[2, "Estimate"],
    f_stat = unname(fit$fstatistic["value"]),
    f_pvalue = coefficient[2, "Pr(>|t|)"],
    ttest_pvalue = coefficient[2, "Pr(>|t|)"]
  )
}))
rownames(balance) <- NULL
utils::write.csv(balance, file.path(tables_dir, "tableA1_balance.csv"),
                  row.names = FALSE)

published_balance <- as.data.frame(suppressMessages(read_excel(
  file.path(original, "Output", "2_Appendix", "TableA1.xlsx"),
  col_names = FALSE, col_types = "text")))
parse_table_number <- function(value) as.numeric(gsub("[()*]", "", value))
balance_rows <- lapply(summary_variables, function(variable) {
  row <- which(published_balance[[1]] == variable)
  stopifnot(length(row) == 1)
  replicated <- balance[balance$variable == variable, ]
  data.frame(
    variable = variable,
    statistic = c("n_control", "mean_control", "sd_control", "n_chatgpt",
                  "mean_chatgpt", "sd_chatgpt", "n_total", "f_stat", "f_pvalue",
                  "n_pair", "ttest_pvalue"),
    published = c(parse_table_number(published_balance[row, 2]),
                  parse_table_number(published_balance[row, 3]),
                  parse_table_number(published_balance[row + 1, 3]),
                  parse_table_number(published_balance[row, 4]),
                  parse_table_number(published_balance[row, 5]),
                  parse_table_number(published_balance[row + 1, 5]),
                  parse_table_number(published_balance[row, 6]),
                  parse_table_number(published_balance[row, 7]),
                  parse_table_number(published_balance[row + 1, 7]),
                  parse_table_number(published_balance[row, 8]),
                  parse_table_number(published_balance[row, 9])),
    replicated = c(replicated$n_control, replicated$mean_control,
                   replicated$sd_control, replicated$n_chatgpt,
                   replicated$mean_chatgpt, replicated$sd_chatgpt,
                   replicated$n_total, replicated$f_stat, replicated$f_pvalue,
                   replicated$n_total, replicated$ttest_pvalue)
  )
})
balance_comparison <- compare_cells(do.call(rbind, balance_rows))
write_comparison(balance_comparison, "tableA1_vs_published.csv")

# 3. Table 1 OLS regressions, columns 1-6.
# Outcomes are applicant-recruiter cover-letter scores standardized using the
# control group's mean and sample SD. Models control for CV score, GPA, MSc,
# age and gender. Each absorbs firm-by-recruiter and school fixed effects.
# Standard errors cluster by applicant ID. Singleton fixed-effect observations
# are removed as in reghdfe. The treatment coefficient is an SD difference.
outcomes <- c("CLTotal_std", "Layout_CL_std", "Intro_CL_std",
              "Experience_CL_std", "Motivation_CL_std", "Closing_CL_std")
outcome_labels <- c("Overall score", "Layout", "Introduction", "Experience",
                    "Motivation", "Closing")
models <- lapply(outcomes, function(outcome) {
  formula <- as.formula(paste0(outcome,
    " ~ treatment + CVTotal + GPA + msc + Age + gender | ",
    "firm_num^recruiter_num + school"))
  feols(formula, data = analysis, cluster = ~IDNumber, fixef.rm = "singleton")
})

regressions <- do.call(rbind, lapply(seq_along(models), function(index) {
  model <- models[[index]]
  outcome <- outcomes[index]
  data.frame(
    column = index, outcome = outcome, label = outcome_labels[index],
    estimate = unname(coef(model)["treatment"]),
    std_error = unname(se(model)["treatment"]),
    t_stat = unname(tstat(model)["treatment"]),
    p_value = unname(pvalue(model)["treatment"]),
    stars = ifelse(pvalue(model)["treatment"] < .01, "***",
                   ifelse(pvalue(model)["treatment"] < .05, "**",
                          ifelse(pvalue(model)["treatment"] < .10, "*", ""))),
    n_obs = nobs(model),
    n_clusters = length(unique(analysis$IDNumber[obs(model)])),
    control_mean = mean(analysis[[outcome]][analysis$treatment == 0], na.rm = TRUE),
    r2 = unname(r2(model, "r2")), within_r2 = unname(r2(model, "wr2"))
  )
}))
utils::write.csv(regressions, file.path(tables_dir, "table1_ols.csv"),
                  row.names = FALSE)

published_table <- readLines(file.path(original, "Output", "1_Main_Paper", "Table1.tex"))
read_table_cells <- function(line) {
  pieces <- trimws(strsplit(line, "&", fixed = TRUE)[[1]])[-1]
  pieces <- gsub("\\\\sym\\{\\**\\}", "", pieces)
  pieces <- gsub("[()]|\\\\", "", pieces)
  suppressWarnings(as.numeric(pieces))
}
estimate_row <- grep("^treatment", published_table)
published_estimate <- read_table_cells(published_table[estimate_row])
published_se <- read_table_cells(published_table[estimate_row + 1])
published_n <- read_table_cells(published_table[grep("^Observations", published_table)])
published_control_mean <- read_table_cells(published_table[grep("^Control Group Mean", published_table)])

# Compare coefficients, standard errors and N at the table's three decimals.
regression_comparison <- rbind(
  data.frame(column = 1:6, statistic = "estimate",
             published = published_estimate[1:6], replicated = regressions$estimate),
  data.frame(column = 1:6, statistic = "std_error",
             published = published_se[1:6], replicated = regressions$std_error),
  data.frame(column = 1:6, statistic = "n_obs",
             published = published_n[1:6], replicated = regressions$n_obs)
)
regression_comparison <- compare_cells(regression_comparison)
write_comparison(regression_comparison, "table1_vs_published.csv")

# Record the published control-mean row for interpretation. Its last reported
# mean is shifted by one column in the original paper's table-generation loop.
control_mean_audit <- data.frame(
  column = 1:7,
  published_control_mean = published_control_mean[1:7],
  own_outcome_control_mean = c(
    regressions$control_mean,
    mean(analysis$Likelihood_Interview[analysis$treatment == 0], na.rm = TRUE)
  ),
  next_column_outcome_control_mean = c(
    regressions$control_mean[-1],
    mean(analysis$Likelihood_Interview[analysis$treatment == 0], na.rm = TRUE),
    mean(analysis$highchance[analysis$treatment == 0], na.rm = TRUE)
  )
)
utils::write.csv(control_mean_audit,
                 file.path(checks_dir, "table1_control_mean_row.csv"),
                 row.names = FALSE)

cat("\nTable 1 treatment estimates, standard errors, and sample sizes\n")
for (index in seq_len(nrow(regressions))) {
  row <- regressions[index, ]
  cat(sprintf("(%d) %-14s %s%s (SE %s), N=%d, p=%s\n",
              row$column, row$label, format3(row$estimate), row$stars,
              format3(row$std_error), row$n_obs, format3(row$p_value)))
}
cat("\nAll requested outputs were written to: ", output_root, "\n", sep = "")
