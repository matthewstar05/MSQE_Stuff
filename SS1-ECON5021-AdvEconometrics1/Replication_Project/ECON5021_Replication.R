# ECON 5021 replication: LLM labor market signals

script <- grep("^--file=", commandArgs(), value = TRUE)
folder <- if (length(script)) dirname(sub("^--file=", "", script)) else "."
root <- Sys.getenv("REPLICATION_ROOT", file.path(folder, "llm-labor-signals-replication"))
raw <- file.path(root, "original_package", "Data", "Experiment_1", "1_Raw")
people <- haven::read_dta(file.path(raw, "personal_info_dataset.dta"))
ratings <- haven::read_dta(file.path(raw, "evaluations.dta"))
stopifnot(!anyDuplicated(people$IDNumber))
data <- merge(ratings, people, by = "IDNumber", sort = FALSE)

# Match the authors' firm, GPA and gender coding.
data$firm[data$IDNumber %in% c("MA31", "NM08")] <- "Ziggo"
data$GPA[data$GPA %in% 0] <- 7.5
data$gender <- match(data$Gender, sort(unique(data$Gender), method = "radix"))
data$msc <- as.integer(data$BSc_MSc == "Master of Science (MSc)")

# Table A1: demographics, one row per applicant.
applicants <- data[!duplicated(data$IDNumber), ]
demographics <- with(applicants, list(
  Dutch = Dutch %in% "Yes", GPA = GPA, "English level" = as.numeric(EnglishLevel),
  "MSc student" = msc, Age = Age, "Economics/Business degree" =
    School %in% "Tilburg School of Economics and Management (TiSEM)" | University %in% "UU",
  "Tilburg University" = University %in% "TiU", Female = gender == 1
))
balance <- lapply(demographics, function(x) {
  control <- x[applicants$treatment == 0 & !is.na(x)]
  chatgpt <- x[applicants$treatment == 1 & !is.na(x)]
  test <- t.test(chatgpt, control, var.equal = TRUE)
  c(Control_N = length(control), Control_mean = mean(control), Control_SD = sd(control),
    ChatGPT_N = length(chatgpt), ChatGPT_mean = mean(chatgpt), ChatGPT_SD = sd(chatgpt),
    Total_N = length(control) + length(chatgpt), F = unname(test$statistic)^2, p = test$p.value)
})
cat("Table A1. Applicant balance (F-test and pooled t-test share the same p-value)\n")
print(round(do.call(rbind, balance), 3), width = 120)

# Table 1, columns 1-6: OLS, firm-by-recruiter and school fixed effects.
outcomes <- c(Overall = "CLTotal", Layout = "CLLayout", Introduction = "CLIntro",
              Experience = "CLExperience", Motivation = "CLMotivation", Closing = "CLClosing")
control <- data$treatment == 0
results <- lapply(outcomes, function(outcome) {
  score <- data[[outcome]]
  data$score <- (score - mean(score[control], na.rm = TRUE)) / sd(score[control], na.rm = TRUE)
  fit <- fixest::feols(score ~ treatment + CVTotal + GPA + msc + Age + gender |
                        firm^recruiter_num + School,
                      data = data, cluster = ~IDNumber, fixef.rm = "singleton")
  c(Estimate = unname(coef(fit)["treatment"]), SE = unname(fixest::se(fit)["treatment"]),
    p = unname(fixest::pvalue(fit)["treatment"]), N = nobs(fit),
    Control_mean = mean(data$score[control], na.rm = TRUE))
})
cat("\nTable 1. Treatment effects in control-group SDs (SEs clustered by applicant)\n")
print(round(do.call(rbind, results), 3))
