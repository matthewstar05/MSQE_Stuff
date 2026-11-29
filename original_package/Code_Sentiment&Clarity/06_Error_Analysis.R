#!/usr/bin/env Rscript

# ========================================================================
# LANGUAGETOOL ERROR ANALYSIS FOR COVER LETTERS
# Based on the methodology from "Algorithmic Writing Assistance Increases Hires"
# ========================================================================

# Load required libraries
library(dplyr)
library(ggplot2)
library(writexl)
library(tidyr)
library(httr)
library(jsonlite)
library(stringr)

# Try to load languagetoolR if available, otherwise use API approach
if(!require(languagetoolR, quietly = TRUE)) {
  print("languagetoolR package not found. Will use LanguageTool API instead.")
  print("Make sure you have internet connection for API calls.")
  use_api <- TRUE
} else {
  print("Using languagetoolR package")
  use_api <- FALSE
}

# ========================================================================
# FUNCTIONS FOR LANGUAGETOOL ERROR CHECKING
# ========================================================================

# Function to check text using LanguageTool API
check_text_api <- function(text, lang = "en-US") {
  if(is.na(text) || text == "" || nchar(text) == 0) {
    return(data.frame(
      capitalization = 0, possible_typo = 0, grammar = 0, punctuation = 0,
      typography = 0, style = 0, miscellaneous = 0, redundant_phrases = 0,
      nonstandard_phrases = 0, commonly_confused_words = 0, collocations = 0,
      semantics = 0, total_errors = 0, stringsAsFactors = FALSE
    ))
  }
  
  # LanguageTool public API endpoint
  url <- "https://api.languagetool.org/v2/check"
  
  # Make API request
  response <- tryCatch({
    POST(url, 
         body = list(
           text = text,
           language = lang
         ),
         encode = "form")
  }, error = function(e) {
    print(paste("API error for text:", substr(text, 1, 50), "..."))
    return(NULL)
  })
  
  if(is.null(response) || status_code(response) != 200) {
    print("API request failed, returning zero errors")
    return(data.frame(
      capitalization = 0, possible_typo = 0, grammar = 0, punctuation = 0,
      typography = 0, style = 0, miscellaneous = 0, redundant_phrases = 0,
      nonstandard_phrases = 0, commonly_confused_words = 0, collocations = 0,
      semantics = 0, total_errors = 0, stringsAsFactors = FALSE
    ))
  }
  
  # Parse JSON response
  result <- content(response, "parsed")
  
  if(is.null(result$matches) || length(result$matches) == 0) {
    return(data.frame(
      capitalization = 0, possible_typo = 0, grammar = 0, punctuation = 0,
      typography = 0, style = 0, miscellaneous = 0, redundant_phrases = 0,
      nonstandard_phrases = 0, commonly_confused_words = 0, collocations = 0,
      semantics = 0, total_errors = 0, stringsAsFactors = FALSE
    ))
  }
  
  # Initialize error counts
  error_counts <- data.frame(
    capitalization = 0, possible_typo = 0, grammar = 0, punctuation = 0,
    typography = 0, style = 0, miscellaneous = 0, redundant_phrases = 0,
    nonstandard_phrases = 0, commonly_confused_words = 0, collocations = 0,
    semantics = 0, stringsAsFactors = FALSE
  )
  
  # Categorize errors based on LanguageTool categories
  for(match in result$matches) {
    category <- tolower(match$rule$category$id)
    issue_type <- tolower(match$rule$issueType)
    rule_id <- tolower(match$rule$id)
    
    # Map LanguageTool categories to our error types (based on original study)
    if(grepl("typo|spell", category) || issue_type == "misspelling") {
      error_counts$possible_typo <- error_counts$possible_typo + 1
    } else if(grepl("case|capital", category) || grepl("uppercase|lowercase", rule_id)) {
      error_counts$capitalization <- error_counts$capitalization + 1
    } else if(grepl("grammar", category) || issue_type == "grammar") {
      error_counts$grammar <- error_counts$grammar + 1
    } else if(grepl("punct", category) || issue_type == "punctuation") {
      error_counts$punctuation <- error_counts$punctuation + 1
    } else if(grepl("typo|space", category) || grepl("whitespace", rule_id)) {
      error_counts$typography <- error_counts$typography + 1
    } else if(grepl("style", category) || issue_type == "style") {
      error_counts$style <- error_counts$style + 1
    } else if(grepl("redundant|repetition", rule_id)) {
      error_counts$redundant_phrases <- error_counts$redundant_phrases + 1
    } else if(grepl("collocation", category)) {
      error_counts$collocations <- error_counts$collocations + 1
    } else if(grepl("semantic", category)) {
      error_counts$semantics <- error_counts$semantics + 1
    } else if(grepl("confused", rule_id) || grepl("confusion", category)) {
      error_counts$commonly_confused_words <- error_counts$commonly_confused_words + 1
    } else if(grepl("informal|nonstandard", rule_id)) {
      error_counts$nonstandard_phrases <- error_counts$nonstandard_phrases + 1
    } else {
      error_counts$miscellaneous <- error_counts$miscellaneous + 1
    }
  }
  
  # Calculate total errors
  error_counts$total_errors <- rowSums(error_counts[,1:12])
  
  return(error_counts)
}

# Function to add delay between API calls (to be respectful)
safe_check_text <- function(text, delay = 1) {
  Sys.sleep(delay)  # Wait between requests
  return(check_text_api(text))
}

# ========================================================================
# LOAD DATA
# ========================================================================

print("=== LOADING COVER LETTER DATA ===")

# Set base directory (parent of Code_Sentiment&Clarity)
get_script_dir <- function() {
  args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", args, value = TRUE)
  if (length(file_arg) > 0) {
    return(normalizePath(dirname(sub("^--file=", "", file_arg)), winslash = "/"))
  }
  if (sys.nframe() > 0) {
    for (i in seq_len(sys.nframe())) {
      ofile <- tryCatch(sys.frame(i)$ofile, error = function(e) NULL)
      if (!is.null(ofile)) return(normalizePath(dirname(ofile), winslash = "/"))
    }
  }
  return(normalizePath(getwd(), winslash = "/"))
}
script_dir <- get_script_dir()
base_dir <- normalizePath(file.path(script_dir, ".."), winslash = "/")

# Define output directories
tables_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")
figures_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")

# Load the readability data with treatment information
input_file <- file.path(base_dir, "Data", "Experiment_1", "4_GPTevals", "cover_letter_readability_with_treatment.rds")

if(!file.exists(input_file)) {
  stop("Error: Could not find the readability data file. Please run the readability analysis first.")
}

df <- readRDS(input_file)

print(paste("Loaded data with", nrow(df), "rows"))
print("Available columns:")
print(colnames(df))

# Filter to only rows with treatment data and valid cover letters
df_analysis <- df %>%
  filter(!is.na(treatment) & !is.na(CoverLetter) & CoverLetter != "")

print(paste("Rows with treatment data and valid cover letters:", nrow(df_analysis)))

if(nrow(df_analysis) == 0) {
  stop("No valid data found for analysis. Check that treatment merge worked properly.")
}

# Show treatment distribution
print("Treatment distribution:")
print(table(df_analysis$treatment_label, useNA = "always"))

# ========================================================================
# COLLAPSE DATA BY IDNUMBER (REMOVE DUPLICATES)
# ========================================================================

print("=== COLLAPSING DATA BY IDNUMBER ===")
print(paste("Rows before collapsing:", nrow(df_analysis)))

# Check for duplicates
duplicates_check <- df_analysis %>%
  group_by(IDNumber) %>%
  summarise(count = n(), .groups = 'drop') %>%
  filter(count > 1)

print(paste("IDNumbers with duplicates:", nrow(duplicates_check)))

if(nrow(duplicates_check) > 0) {
  print("Sample of duplicated IDNumbers:")
  print(head(duplicates_check))
  
  # Collapse the data by IDNumber
  # For text columns: take the first non-empty value
  # For numeric columns: take the mean
  # For treatment/demographic columns: take the first value (should be same across duplicates)
  
  df_collapsed <- df_analysis %>%
    group_by(IDNumber) %>%
    summarise(
      # Text columns - take first non-empty
      Firm = first(Firm[!is.na(Firm) & Firm != ""]),
      CoverLetter = first(CoverLetter[!is.na(CoverLetter) & CoverLetter != ""]),
      Introduction = first(Introduction[!is.na(Introduction) & Introduction != ""]),
      Closing = first(Closing[!is.na(Closing) & Closing != ""]),
      CV = first(CV[!is.na(CV) & CV != ""]),
      
      # Readability scores - take mean if multiple, first if single
      cl_flesch_ease = mean(cl_flesch_ease, na.rm = TRUE),
      cl_flesch_kincaid = mean(cl_flesch_kincaid, na.rm = TRUE),
      intro_flesch_ease = mean(intro_flesch_ease, na.rm = TRUE),
      intro_flesch_kincaid = mean(intro_flesch_kincaid, na.rm = TRUE),
      closing_flesch_ease = mean(closing_flesch_ease, na.rm = TRUE),
      closing_flesch_kincaid = mean(closing_flesch_kincaid, na.rm = TRUE),
      
      # Treatment and demographic variables - should be same across duplicates
      treatment = first(treatment),
      treatment_label = first(treatment_label),
      Gender = first(Gender),
      Age = first(Age),
      
      # Other flags
      empty_coverletter = first(empty_coverletter),
      
      .groups = 'drop'
    )
  
  # Replace df_analysis with collapsed version
  df_analysis <- df_collapsed
  
  print(paste("Rows after collapsing:", nrow(df_analysis)))
  print("Data successfully collapsed by IDNumber!")
  
} else {
  print("No duplicates found - data already unique by IDNumber")
}

# ========================================================================
# ERROR CHECKING WITH LANGUAGETOOL
# ========================================================================

print("=== STARTING LANGUAGETOOL ERROR ANALYSIS ===")
print("This may take several minutes depending on the number of cover letters...")

# Add word count if not present
if(!"num_words" %in% colnames(df_analysis)) {
  df_analysis <- df_analysis %>%
    mutate(num_words = str_count(CoverLetter, "\\S+"))  # Count words
}

# Initialize progress tracking
total_texts <- nrow(df_analysis)
current_text <- 0

# Apply error checking to each cover letter
print("Checking errors for each cover letter...")

error_results <- list()

for(i in 1:nrow(df_analysis)) {
  current_text <- current_text + 1
  
  if(current_text %% 10 == 0) {
    print(paste("Progress:", current_text, "/", total_texts, "texts processed"))
  }
  
  text <- df_analysis$CoverLetter[i]
  
  # Check errors
  errors <- safe_check_text(text, delay = 0.5)  # 0.5 second delay between requests
  
  error_results[[i]] <- errors
}

print("Error checking completed!")

# Combine results
error_df <- do.call(rbind, error_results)

# Combine with original data
df_final <- cbind(df_analysis, error_df)

# Calculate error rates
df_final <- df_final %>%
  mutate(
    error_rate = total_errors / pmax(num_words, 1),  # Avoid division by zero
    correct_rate = 1 - error_rate
  )

# ========================================================================
# SUMMARY STATISTICS BY TREATMENT
# ========================================================================

print("=== ERROR ANALYSIS BY TREATMENT GROUP ===")

# Overall error summary
error_summary <- df_final %>%
  group_by(treatment_label) %>%
  summarise(
    n = n(),
    
    # Error counts
    mean_total_errors = mean(total_errors, na.rm = TRUE),
    sd_total_errors = sd(total_errors, na.rm = TRUE),
    
    # Error rates
    mean_error_rate = mean(error_rate, na.rm = TRUE),
    sd_error_rate = sd(error_rate, na.rm = TRUE),
    
    # Specific error types
    mean_spelling = mean(possible_typo, na.rm = TRUE),
    mean_grammar = mean(grammar, na.rm = TRUE),
    mean_punctuation = mean(punctuation, na.rm = TRUE),
    mean_capitalization = mean(capitalization, na.rm = TRUE),
    mean_style = mean(style, na.rm = TRUE),
    
    # Word counts
    mean_words = mean(num_words, na.rm = TRUE),
    
    .groups = 'drop'
  )

print("Error Summary by Treatment:")
print(error_summary)

# Detailed error type summary
error_types_summary <- df_final %>%
  select(treatment_label, possible_typo, capitalization, grammar, punctuation, 
         typography, style, commonly_confused_words, redundant_phrases, 
         nonstandard_phrases, collocations, semantics, miscellaneous) %>%
  group_by(treatment_label) %>%
  summarise_all(mean, na.rm = TRUE)

print("Detailed Error Types by Treatment:")
print(error_types_summary)

# ========================================================================
# STATISTICAL TESTS
# ========================================================================

print("=== STATISTICAL TESTS ===")

# T-tests for main error measures
total_errors_test <- t.test(total_errors ~ treatment_label, data = df_final)
print("Total Errors t-test:")
print(total_errors_test)

error_rate_test <- t.test(error_rate ~ treatment_label, data = df_final)
print("Error Rate t-test:")
print(error_rate_test)

spelling_test <- t.test(possible_typo ~ treatment_label, data = df_final)
print("Spelling Errors t-test:")
print(spelling_test)

grammar_test <- t.test(grammar ~ treatment_label, data = df_final)
print("Grammar Errors t-test:")
print(grammar_test)

# ========================================================================
# T-TEST RESULTS TABLE
# ========================================================================

print("=== T-TEST RESULTS TABLE ===")

# Calculate effect sizes (Cohen's d) for main error measures
cohens_d_total <- abs(total_errors_test$estimate[1] - total_errors_test$estimate[2]) / 
  sqrt(((error_summary$n[1]-1) * error_summary$sd_total_errors[1]^2 + 
          (error_summary$n[2]-1) * error_summary$sd_total_errors[2]^2) / 
         (error_summary$n[1] + error_summary$n[2] - 2))

cohens_d_rate <- abs(error_rate_test$estimate[1] - error_rate_test$estimate[2]) / 
  sqrt(((error_summary$n[1]-1) * error_summary$sd_error_rate[1]^2 + 
          (error_summary$n[2]-1) * error_summary$sd_error_rate[2]^2) / 
         (error_summary$n[1] + error_summary$n[2] - 2))

# Get means for spelling and grammar from summary
spelling_means <- error_summary$mean_spelling
grammar_means <- error_summary$mean_grammar

# Calculate Cohen's d for spelling and grammar (approximate)
spelling_cohens_d <- abs(spelling_test$estimate[1] - spelling_test$estimate[2]) / 
  sqrt(var(df_final$possible_typo, na.rm = TRUE))

grammar_cohens_d <- abs(grammar_test$estimate[1] - grammar_test$estimate[2]) / 
  sqrt(var(df_final$grammar, na.rm = TRUE))

# Create comprehensive t-test results table
ttest_results <- data.frame(
  Measure = c("Total Errors", "Error Rate", "Spelling Errors", "Grammar Errors"),
  No_ChatGPT_Mean = c(round(total_errors_test$estimate[1], 2),
                      round(error_rate_test$estimate[1], 4),
                      round(spelling_test$estimate[1], 2),
                      round(grammar_test$estimate[1], 2)),
  ChatGPT_Mean = c(round(total_errors_test$estimate[2], 2),
                   round(error_rate_test$estimate[2], 4),
                   round(spelling_test$estimate[2], 2),
                   round(grammar_test$estimate[2], 2)),
  Difference = c(round(total_errors_test$estimate[2] - total_errors_test$estimate[1], 2),
                 round(error_rate_test$estimate[2] - error_rate_test$estimate[1], 4),
                 round(spelling_test$estimate[2] - spelling_test$estimate[1], 2),
                 round(grammar_test$estimate[2] - grammar_test$estimate[1], 2)),
  t_statistic = c(round(total_errors_test$statistic, 3),
                  round(error_rate_test$statistic, 3),
                  round(spelling_test$statistic, 3),
                  round(grammar_test$statistic, 3)),
  p_value = c(round(total_errors_test$p.value, 4),
              round(error_rate_test$p.value, 4),
              round(spelling_test$p.value, 4),
              round(grammar_test$p.value, 4)),
  Cohens_d = c(round(cohens_d_total, 3),
               round(cohens_d_rate, 3),
               round(spelling_cohens_d, 3),
               round(grammar_cohens_d, 3)),
  Significant = c(ifelse(total_errors_test$p.value < 0.05, "Yes", "No"),
                  ifelse(error_rate_test$p.value < 0.05, "Yes", "No"),
                  ifelse(spelling_test$p.value < 0.05, "Yes", "No"),
                  ifelse(grammar_test$p.value < 0.05, "Yes", "No")),
  Effect_Size = c(ifelse(cohens_d_total < 0.2, "Negligible",
                         ifelse(cohens_d_total < 0.5, "Small", 
                                ifelse(cohens_d_total < 0.8, "Medium", "Large"))),
                  ifelse(cohens_d_rate < 0.2, "Negligible",
                         ifelse(cohens_d_rate < 0.5, "Small", 
                                ifelse(cohens_d_rate < 0.8, "Medium", "Large"))),
                  ifelse(spelling_cohens_d < 0.2, "Negligible",
                         ifelse(spelling_cohens_d < 0.5, "Small", 
                                ifelse(spelling_cohens_d < 0.8, "Medium", "Large"))),
                  ifelse(grammar_cohens_d < 0.2, "Negligible",
                         ifelse(grammar_cohens_d < 0.5, "Small", 
                                ifelse(grammar_cohens_d < 0.8, "Medium", "Large"))))
)

print("ERROR ANALYSIS T-TEST RESULTS:")
print(ttest_results)

# Save the t-test results table
write.csv(ttest_results, paste0(tables_dir, "error_analysis_ttest_results.csv"), row.names = FALSE)
write_xlsx(ttest_results, paste0(tables_dir, "error_analysis_ttest_results.xlsx"))

# ========================================================================
# VISUALIZATIONS
# ========================================================================

print("=== CREATING ERROR VISUALIZATIONS ===")

# Plot 1: Total errors by treatment
p1 <- ggplot(df_final, aes(x = treatment_label, y = total_errors, fill = treatment_label)) +
  geom_boxplot(alpha = 0.7) +
  geom_jitter(width = 0.2, alpha = 0.5) +
  labs(
    title = "Total Errors by Treatment",
    subtitle = "Lower = better writing quality",
    x = "Treatment Group",
    y = "Total Number of Errors",
    fill = "Treatment"
  ) +
  theme_minimal() +
  scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB")) +
  theme(legend.position = "none")

# Plot 2: Error rate by treatment
p2 <- ggplot(df_final, aes(x = treatment_label, y = error_rate, fill = treatment_label)) +
  geom_boxplot(alpha = 0.7) +
  geom_jitter(width = 0.2, alpha = 0.5) +
  labs(
    title = "Error Rate by Treatment",
    subtitle = "Errors per word (lower = better)",
    x = "Treatment Group",
    y = "Error Rate (errors/word)",
    fill = "Treatment"
  ) +
  theme_minimal() +
  scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB")) +
  theme(legend.position = "none")

# Plot 3: Error types breakdown
error_types_long <- df_final %>%
  select(treatment_label, possible_typo, grammar, punctuation, capitalization, style) %>%
  pivot_longer(cols = c(possible_typo, grammar, punctuation, capitalization, style),
               names_to = "error_type", values_to = "error_count") %>%
  mutate(error_type = case_when(
    error_type == "possible_typo" ~ "Spelling",
    error_type == "grammar" ~ "Grammar", 
    error_type == "punctuation" ~ "Punctuation",
    error_type == "capitalization" ~ "Capitalization",
    error_type == "style" ~ "Style"
  ))

p3 <- ggplot(error_types_long, aes(x = error_type, y = error_count, fill = treatment_label)) +
  geom_boxplot(alpha = 0.7) +
  labs(
    title = "Error Types by Treatment",
    subtitle = "Breakdown of different error categories",
    x = "Error Type",
    y = "Number of Errors",
    fill = "Treatment"
  ) +
  theme_minimal() +
  scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB")) +
  theme(axis.text.x = element_text(angle = 45, hjust = 1))

# Plot 4: Error rate distribution
p4 <- ggplot(df_final, aes(x = error_rate, fill = treatment_label)) +
  geom_density(alpha = 0.6) +
  labs(
    title = "Distribution of Error Rates by Treatment",
    x = "Error Rate (errors per word)",
    y = "Density",
    fill = "Treatment"
  ) +
  theme_minimal() +
  scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB"))

# ========================================================================
# SAVE RESULTS
# ========================================================================

# Define output directories
tables_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")
figures_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")

# Create directories if they don't exist
if (!dir.exists(tables_dir)) {
  dir.create(tables_dir, recursive = TRUE)
  print(paste("Created directory:", tables_dir))
}

if (!dir.exists(figures_dir)) {
  dir.create(figures_dir, recursive = TRUE)
  print(paste("Created directory:", figures_dir))
}

# Save data files
saveRDS(df_final, paste0(tables_dir, "cover_letter_with_errors_and_treatment.rds"))
write.csv(df_final, paste0(tables_dir, "cover_letter_with_errors_and_treatment.csv"), row.names = FALSE)
write_xlsx(df_final, paste0(tables_dir, "cover_letter_with_errors_and_treatment.xlsx"))

# Save plots
ggsave(paste0(figures_dir, "errors_total_by_treatment.pdf"), p1, width = 8, height = 6, dpi = 300)
ggsave(paste0(figures_dir, "errors_rate_by_treatment.pdf"), p2, width = 8, height = 6, dpi = 300)
ggsave(paste0(figures_dir, "errors_types_by_treatment.pdf"), p3, width = 10, height = 6, dpi = 300)
ggsave(paste0(figures_dir, "errors_rate_distribution.pdf"), p4, width = 10, height = 6, dpi = 300)

# Print plots
print(p1)
print(p2)
print(p3)
print(p4)

print("=== FILES SAVED ===")
print(paste0("1. ", tables_dir, "cover_letter_with_errors_and_treatment.rds"))
print(paste0("2. ", tables_dir, "cover_letter_with_errors_and_treatment.csv"))
print(paste0("3. ", tables_dir, "cover_letter_with_errors_and_treatment.xlsx"))
print(paste0("4. ", figures_dir, "errors_total_by_treatment.pdf"))
print(paste0("5. ", figures_dir, "errors_rate_by_treatment.pdf"))
print(paste0("6. ", figures_dir, "errors_types_by_treatment.pdf"))
print(paste0("7. ", figures_dir, "errors_rate_distribution.pdf"))
print(paste0("8. ", tables_dir, "error_analysis_ttest_results.csv (t-test results table)"))
print(paste0("9. ", tables_dir, "error_analysis_ttest_results.xlsx (t-test results table)"))

print("=== ANALYSIS COMPLETE ===")
print("Summary: Check the plots and statistical tests above to see if ChatGPT reduces errors like Grammarly did in the original study!")