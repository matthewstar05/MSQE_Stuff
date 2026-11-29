# Step 2: Online Appendix Table A1, "Balance Table: Demographics".
#
# Stata original (original_package/Code/2_Analysis/2_App_Analysis_code.do, Table A1):
#   collapse (mean) treatment dutch GPA eng msc Age Econ_Business TiU Female, by(IDNumber)
#   replace msc = msc - 1
#   iebaltab dutch GPA eng msc Age Econ_Business TiU Female, grpvar(treatment) ///
#       stats(desc(sd) pair(p)) feqtest
# iebaltab's pairwise test is the OLS regression var ~ treatment with classical
# standard errors (equivalent to a pooled-variance two-sample t-test). With two
# groups, its F-test for equality across groups is the same test: F = t^2.

source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))), "_common.R"))
suppressPackageStartupMessages(library(readxl))

d <- readRDS(ANALYSIS_RDS)
vars <- c("dutch", "GPA", "eng", "msc", "Age", "Econ_Business", "TiU", "Female")
labels <- c(dutch = "Dutch", GPA = "GPA", eng = "English level (1-7)", msc = "MSc student",
            Age = "Age", Econ_Business = "Economics/Business degree", TiU = "Tilburg University",
            Female = "Female")

applicants <- d |>
  group_by(IDNumber) |>
  summarise(across(all_of(c("treatment", vars)), mean), .groups = "drop") |>
  mutate(msc = msc - 1)   # MSc coded 2, BSc 1 -> 0/1 dummy
cat(sprintf("Applicant-level sample: %d (control %d, ChatGPT %d)\n", nrow(applicants),
            sum(applicants$treatment == 0), sum(applicants$treatment == 1)))

tab <- do.call(rbind, lapply(vars, function(v) {
  x <- applicants[[v]]; g <- applicants$treatment
  keep <- !is.na(x)
  fit <- summary(lm(x[keep] ~ g[keep]))
  co  <- fit$coefficients
  data.frame(
    variable = v, label = labels[[v]],
    n_control = sum(keep & g == 0), mean_control = mean(x[keep & g == 0]), sd_control = sd(x[keep & g == 0]),
    n_chatgpt = sum(keep & g == 1), mean_chatgpt = mean(x[keep & g == 1]), sd_chatgpt = sd(x[keep & g == 1]),
    n_total = sum(keep),
    difference = co[2, "Estimate"],
    f_stat = unname(fit$fstatistic["value"]),
    f_pvalue = co[2, "Pr(>|t|)"],
    ttest_pvalue = co[2, "Pr(>|t|)"]
  )
}))
rownames(tab) <- NULL
utils::write.csv(tab, file.path(OUT_TAB, "tableA1_balance.csv"), row.names = FALSE)

# Readable version in the paper's layout.
fmt <- fmt3
md <- data.frame(
  Variable = tab$label,
  `Control mean (SD)` = paste0(fmt(tab$mean_control), " (", fmt(tab$sd_control), ")"),
  `ChatGPT mean (SD)` = paste0(fmt(tab$mean_chatgpt), " (", fmt(tab$sd_chatgpt), ")"),
  `F-stat` = fmt(tab$f_stat), `F p-value` = fmt(tab$f_pvalue),
  `(1)-(2) t-test p-value` = fmt(tab$ttest_pvalue),
  check.names = FALSE
)
writeLines(c("# Table A1: Balance Table: Demographics (replication)", "",
             sprintf("Applicant-level means; N = %d (control %d, ChatGPT %d).", tab$n_total[1],
                     tab$n_control[1], tab$n_chatgpt[1]), "",
             knitr::kable(md, format = "pipe", align = "lccccc")),
           file.path(OUT_TAB, "tableA1_balance.md"))

# ---- Compare with the authors' published TableA1.xlsx ------------------------
pub <- suppressMessages(read_excel(file.path(ORIG, "Output", "2_Appendix", "TableA1.xlsx"),
                                   col_names = FALSE, col_types = "text"))
pub <- as.data.frame(pub)
num <- function(s) as.numeric(gsub("[()*]", "", s))
rows <- list()
for (v in vars) {
  r <- which(pub[[1]] == v)
  stopifnot(length(r) == 1)
  mine <- tab[tab$variable == v, ]
  rows[[v]] <- data.frame(
    variable = v,
    statistic = c("n_control", "mean_control", "sd_control", "n_chatgpt", "mean_chatgpt",
                  "sd_chatgpt", "n_total", "f_stat", "f_pvalue", "n_pair", "ttest_pvalue"),
    published = c(num(pub[r, 2]), num(pub[r, 3]), num(pub[r + 1, 3]), num(pub[r, 4]),
                  num(pub[r, 5]), num(pub[r + 1, 5]), num(pub[r, 6]), num(pub[r, 7]),
                  num(pub[r + 1, 7]), num(pub[r, 8]), num(pub[r, 9])),
    replicated = c(mine$n_control, mine$mean_control, mine$sd_control, mine$n_chatgpt,
                   mine$mean_chatgpt, mine$sd_chatgpt, mine$n_total, mine$f_stat,
                   mine$f_pvalue, mine$n_total, mine$ttest_pvalue)
  )
}
ok <- write_check(compare_cells(do.call(rbind, rows)), "tableA1_vs_published")
if (!ok) stop("Table A1 replication does not match the published table")
