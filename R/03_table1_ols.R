# Step 3: Table 1, "Effect of ChatGPT on Cover Letter", columns (1)-(6).
#
# Stata original (original_package/Code/2_Analysis/1_Main_Analysis_code.do, Table 1):
#   reghdfe y treatment CVTotal GPA msc Age gender, ///
#       absorb(firm_num#recruiter school) vce(cluster IDNumber)
# `recruiter` is Stata's abbreviation of the variable `recruiter_num`.
# fixest equivalents: `firm_num^recruiter_num + school` fixed effects, SEs
# clustered by applicant, singletons dropped (reghdfe's default). fixest's
# default small-sample correction (nested fixed effects not counted, G/(G-1)
# cluster adjustment, t(G-1) inference) matches reghdfe's.
# Columns (7)-(8) are ordered logit / logit models and are not part of this OLS
# replication; see the README roadmap.

source(file.path(dirname(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))), "_common.R"))
suppressPackageStartupMessages(library(fixest))

d <- readRDS(ANALYSIS_RDS)

outcomes <- c("CLTotal_std", "Layout_CL_std", "Intro_CL_std", "Experience_CL_std",
              "Motivation_CL_std", "Closing_CL_std")
labels <- c("Overall score", "Layout", "Introduction", "Experience", "Motivation", "Closing")
controls <- "CVTotal + GPA + msc + Age + gender"

models <- lapply(outcomes, function(y) {
  feols(as.formula(sprintf("%s ~ treatment + %s | firm_num^recruiter_num + school", y, controls)),
        data = d, cluster = ~IDNumber, fixef.rm = "singleton")
})
names(models) <- outcomes

tab <- do.call(rbind, lapply(seq_along(models), function(i) {
  m <- models[[i]]; y <- outcomes[i]
  data.frame(
    column = i, outcome = y, label = labels[i],
    estimate = unname(coef(m)["treatment"]),
    std_error = unname(se(m)["treatment"]),
    t_stat = unname(tstat(m)["treatment"]),
    p_value = unname(pvalue(m)["treatment"]),
    stars = stars(unname(pvalue(m)["treatment"])),
    n_obs = nobs(m),
    n_clusters = length(unique(d$IDNumber[obs(m)])),
    control_mean = mean(d[[y]][d$treatment == 0], na.rm = TRUE),
    r2 = unname(r2(m, "r2")),
    within_r2 = unname(r2(m, "wr2"))
  )
}))
utils::write.csv(tab, file.path(OUT_TAB, "table1_ols.csv"), row.names = FALSE)

fmt <- fmt3
md <- rbind(
  c("ChatGPT treatment", paste0(fmt(tab$estimate), tab$stars)),
  c("", paste0("(", fmt(tab$std_error), ")")),
  c("Control group mean", fmt(tab$control_mean)),
  c("Observations", as.character(tab$n_obs)),
  c("Applicants (clusters)", as.character(tab$n_clusters))
)
colnames(md) <- c("", sprintf("(%d) %s", tab$column, tab$label))
writeLines(c("# Table 1: Effect of ChatGPT on Cover Letter, columns (1)-(6) (replication)", "",
             "Outcome: recruiter score standardized by the control group. Controls: CV score, GPA, MSc, age, gender.",
             "Fixed effects: recruiter x firm and school. Standard errors clustered by applicant in parentheses.",
             "* p<0.10, ** p<0.05, *** p<0.01.", "",
             knitr::kable(md, format = "pipe", align = c("l", rep("c", 6)))),
           file.path(OUT_TAB, "table1_ols.md"))
cat(paste(readLines(file.path(OUT_TAB, "table1_ols.md")), collapse = "\n"), "\n\n")

# ---- Compare with the authors' published Table1.tex --------------------------
tex <- readLines(file.path(ORIG, "Output", "1_Main_Paper", "Table1.tex"))
cells <- function(line) {
  parts <- trimws(strsplit(sub("\\\\\\\\\\s*$", "", line), "&", fixed = TRUE)[[1]])[-1]
  as.numeric(gsub("[()]|\\\\sym\\{\\**\\}", "", parts))
}
b_line  <- grep("^treatment", tex)
pub_b   <- cells(tex[b_line])
pub_se  <- cells(tex[b_line + 1])
pub_n   <- cells(tex[grep("^Observations", tex)])
pub_cgm <- cells(tex[grep("^Control Group Mean", tex)])

chk <- rbind(
  data.frame(column = 1:6, statistic = "estimate",  published = pub_b[1:6],  replicated = tab$estimate),
  data.frame(column = 1:6, statistic = "std_error", published = pub_se[1:6], replicated = tab$std_error),
  data.frame(column = 1:6, statistic = "n_obs",     published = pub_n[1:6],  replicated = tab$n_obs)
)
ok <- write_check(compare_cells(chk), "table1_vs_published")

# Published "Control Group Mean" row: reported, not part of the pass/fail check.
# In the authors' loop, `estadd scalar` runs before the column's model is
# estimated, so each mean attaches to the previous column. Column (6) therefore
# shows the control mean of Likelihood_Interview (col 7's outcome) and column (7)
# shows that of highchance. The standardized outcomes' own control means are 0.
shift <- data.frame(
  column = 1:7,
  published_control_mean = pub_cgm[1:7],
  own_outcome_control_mean = c(tab$control_mean,
                               mean(d$Likelihood_Interview[d$treatment == 0], na.rm = TRUE)),
  next_column_outcome_control_mean = c(tab$control_mean[-1],
                                       mean(d$Likelihood_Interview[d$treatment == 0], na.rm = TRUE),
                                       mean(d$highchance[d$treatment == 0], na.rm = TRUE))
)
utils::write.csv(shift, file.path(OUT_CHK, "table1_control_mean_row.csv"), row.names = FALSE)
cat("Published 'Control Group Mean' row vs. own-outcome and next-column control means:\n")
print(data.frame(lapply(shift, function(x) if (is.double(x)) fmt3(x) else x)), row.names = FALSE)

if (!ok) stop("Table 1 replication does not match the published table")
