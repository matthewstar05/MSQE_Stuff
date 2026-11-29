# Step 1: rebuild the Experiment 1 analysis dataset from the authors' raw files.
#
# R port of original_package/Code/1_Cleaning/Experiment_1/01_cleaning_dataset.do.
# Inputs (unchanged author files):
#   original_package/Data/Experiment_1/1_Raw/evaluations.dta          (274 recruiter evaluations)
#   original_package/Data/Experiment_1/1_Raw/personal_info_dataset.dta (237 registered applicants)
# Output:
#   data/derived/experiment1_analysis.rds  (one row per applicant x recruiter evaluation)
#   outputs/checks/experiment1_rebuild_vs_authors.csv
# The rebuilt file is compared, variable by variable, with the authors'
# FinalData_forAnalysis.dta. Later steps use the rebuilt file, not the authors' one.

source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))), "_common.R"))

ev <- zap_labels(read_dta(file.path(ORIG_DATA, "1_Raw", "evaluations.dta")))
pi <- zap_labels(read_dta(file.path(ORIG_DATA, "1_Raw", "personal_info_dataset.dta")))
stopifnot(!anyDuplicated(pi$IDNumber))

# merge m:1 IDNumber ... ; keep if _merge == 3  (drops no-shows)
d <- inner_join(ev, pi, by = "IDNumber", relationship = "many-to-one")
cat(sprintf("Merged: %d evaluations x %d applicants -> %d rows, %d applicants\n",
            nrow(ev), nrow(pi), nrow(d), n_distinct(d$IDNumber)))

# Two students asked to be assigned to a different firm.
d$firm[d$IDNumber %in% c("MA31", "NM08")] <- "Ziggo"

d <- d |>
  mutate(
    gender   = stata_encode(Gender),       # 1 = Female, 2 = Male, 3 = Non-binary (alphabetical)
    school   = stata_encode(School),
    msc      = stata_encode(BSc_MSc),      # 1 = BSc, 2 = MSc
    firm_num = stata_encode(firm),
    dutch    = as.numeric(Dutch %in% "Yes"),
    eng      = suppressWarnings(as.numeric(EnglishLevel)),
    Econ_Business = as.numeric(School %in% "Tilburg School of Economics and Management (TiSEM)" |
                                 University %in% "UU"),  # workshop offered only to Econ/Business students in Utrecht
    TiU      = as.numeric(University %in% "TiU")
  ) |>
  rename(
    Layout_CL = CLLayout, Intro_CL = CLIntro, Experience_CL = CLExperience,
    Motivation_CL = CLMotivation, Closing_CL = CLClosing,
    Layout_CV = CVLayout, Education_CV = CVEducation, Experience_CV = CVExperience,
    ExtraCurr_CV = CVExtraCurr,
    Likelihood_Interview = Scale15LikelihoodtoIntervi
  ) |>
  mutate(
    Female = as.numeric(gender %in% 1),
    GPA = ifelse(!is.na(GPA) & GPA == 0, 7.5, GPA),   # 7.5 = pre-RCT sample mean GPA
    Likelihood_Interview = ifelse(!is.na(Likelihood_Interview) & Likelihood_Interview == 3.5,
                                  4, Likelihood_Interview),
    # Stata treats missing as +infinity, so `Likelihood_Interview > 3` is true for missing.
    highchance = as.numeric(is.na(Likelihood_Interview) | Likelihood_Interview > 3)
  )

# Standardize scores using the control group's mean and SD (row level, sample SD).
std_vars <- c("CLTotal", "Layout_CL", "Intro_CL", "Experience_CL", "Motivation_CL", "Closing_CL",
              "CVTotal", "Layout_CV", "Education_CV", "Experience_CV", "ExtraCurr_CV")
for (v in std_vars) {
  ctrl <- d[[v]][d$treatment == 0]
  d[[paste0(v, "_std")]] <- (d[[v]] - mean(ctrl, na.rm = TRUE)) / sd(ctrl, na.rm = TRUE)
}

d <- d |>
  select(-any_of(c("Session", "Gender", "Dutch", "School", "BSc_MSc", "Q8_TiSEM_BSC_1",
                   "Q8_TLS_BSC_1", "Q8_TSBS_BSC_1", "Q8_TSHD_BSC_1", "Q8_TSC_BSC_1", "Year",
                   "Q10_TiSEM_MSC_1", "Q10_TLS_MSC_1", "Q10_TSBS_MSC_1", "Q10_TSHD_MSC_1",
                   "Q10_TSC_MSC_1", "Q10_UU_Course", "EnglishLevel"))) |>
  arrange(IDNumber, recruiter_num)

saveRDS(d, ANALYSIS_RDS)
cat(sprintf("Saved %s (%d rows, %d columns)\n", rel(ANALYSIS_RDS), nrow(d), ncol(d)))

# ---- Check against the authors' FinalData_forAnalysis.dta ---------------------
a <- zap_labels(read_dta(file.path(ORIG_DATA, "2_Final", "FinalData_forAnalysis.dta"))) |>
  arrange(IDNumber, recruiter_num)
stopifnot(nrow(a) == nrow(d), identical(a$IDNumber, d$IDNumber))

common  <- intersect(names(a), names(d))
only_a  <- setdiff(names(a), names(d))
only_us <- setdiff(names(d), names(a))
chk <- do.call(rbind, lapply(common, function(v) {
  x <- d[[v]]; y <- a[[v]]
  if (is.numeric(x) && is.numeric(y)) {
    # The authors' generated variables are Stata floats (about 7 significant digits).
    diff <- max(abs(x - y), na.rm = TRUE)
    ok <- identical(is.na(x), is.na(y)) && diff < 1e-5
  } else {
    diff <- NA
    ok <- identical(as.character(x), as.character(y))
  }
  data.frame(variable = v, max_abs_diff = diff, identical_missing = identical(is.na(x), is.na(y)),
             match = ok)
}))
utils::write.csv(chk, file.path(OUT_CHK, "experiment1_rebuild_vs_authors.csv"), row.names = FALSE)
cat(sprintf("Rebuild check: %d/%d shared variables match the authors' final data\n",
            sum(chk$match), nrow(chk)))
if (length(only_a))  cat("  Only in authors' file: ", paste(only_a, collapse = ", "), "\n")
if (length(only_us)) cat("  Only in rebuilt file:  ", paste(only_us, collapse = ", "), "\n")
if (!all(chk$match)) {
  print(chk[!chk$match, ])
  stop("Rebuilt Experiment 1 data does not match the authors' FinalData_forAnalysis.dta")
}
