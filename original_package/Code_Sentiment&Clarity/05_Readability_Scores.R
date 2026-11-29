#!/usr/bin/env Rscript

# Load required libraries
library(readxl)           # For reading Excel files
library(dplyr)            # For data manipulation
library(quanteda.textstats) # For readability calculations
library(haven)            # For reading .dta files
library(ggplot2)          # For plotting
library(writexl)          # For writing Excel files
library(tidyr)            # For data reshaping

# Note: If you get path errors, try using forward slashes (/) instead of backslashes (\)
# Or use file.choose() to select the file interactively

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

# Read the Excel file
file_path <- file.path(base_dir, "Data", "Experiment_1", "1_Raw", "CL_Sentiment.xlsx")
df.raw <- read_excel(file_path)

# Define output directories
tables_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")
figures_dir <- paste0(file.path(base_dir, "Data", "Experiment_1", "4_GPTevals"), "/")

# Clean and prepare the data
df <- df.raw %>%
  # Select relevant columns (add others if needed)
  select(`Unique ID`, Firm, CoverLetter, Introduction, Closing, CV) %>%
  # Filter out AEGON/Aegon (case insensitive)
  filter(!grepl("aegon", Firm, ignore.case = TRUE)) %>%
  # Remove rows with empty cover letters
  filter(!is.na(CoverLetter) & CoverLetter != "" & CoverLetter != " ") %>%
  # Create a flag for empty profiles (like in original code)
  mutate(empty_coverletter = ifelse(is.na(CoverLetter) | CoverLetter == "", 1, 0))

print(paste("Original rows:", nrow(df.raw)))
print(paste("Rows with valid cover letters:", nrow(df)))

# Check what readability measures are available
print("Checking available readability measures...")
test_text <- "This is a test sentence to check available measures."
available_measures <- try(textstat_readability(test_text), silent = TRUE)
if (!inherits(available_measures, "try-error")) {
  print("Available readability measures:")
  print(colnames(available_measures))
} else {
  print("Using default measures: Flesch and Flesch-Kincaid")
}

# Compute readability scores for CoverLetter
print("Computing readability scores for Cover Letters...")

df.readability <- df %>%
  mutate(
    # Flesch Reading Ease Score (0-100, higher = easier to read)
    cl_flesch_ease = textstat_readability(CoverLetter, measure = "Flesch") %>% pull('Flesch'),
    
    # Flesch-Kincaid Grade Level (grade level required to understand)
    cl_flesch_kincaid = textstat_readability(CoverLetter, measure = "Flesch.Kincaid") %>% pull('Flesch.Kincaid')
  )

# Optional: Compute readability for other text columns
print("Computing readability scores for other text columns...")

# For Introduction column (if not empty)
df.readability <- df.readability %>%
  mutate(
    intro_flesch_ease = ifelse(!is.na(Introduction) & Introduction != "", 
                               textstat_readability(Introduction, measure = "Flesch") %>% pull('Flesch'), 
                               NA),
    intro_flesch_kincaid = ifelse(!is.na(Introduction) & Introduction != "", 
                                  textstat_readability(Introduction, measure = "Flesch.Kincaid") %>% pull('Flesch.Kincaid'), 
                                  NA)
  )

# For Closing column (if not empty)
df.readability <- df.readability %>%
  mutate(
    closing_flesch_ease = ifelse(!is.na(Closing) & Closing != "", 
                                 textstat_readability(Closing, measure = "Flesch") %>% pull('Flesch'), 
                                 NA),
    closing_flesch_kincaid = ifelse(!is.na(Closing) & Closing != "", 
                                    textstat_readability(Closing, measure = "Flesch.Kincaid") %>% pull('Flesch.Kincaid'), 
                                    NA)
  )

# Display summary statistics
print("=== COVER LETTER READABILITY SUMMARY ===")
print("Flesch Reading Ease Score (0-100, higher = easier):")
print(summary(df.readability$cl_flesch_ease))

print("Flesch-Kincaid Grade Level (grade level needed):")
print(summary(df.readability$cl_flesch_kincaid))

# ========================================================================
# MERGE WITH TREATMENT DATA (THIS CREATES df.final!)
# ========================================================================

print("=== MERGING WITH TREATMENT DATA ===")

# Read the treatment data (Stata .dta file)
treatment_file <- file.path(base_dir, "Data", "Experiment_1", "2_Final", "FinalData_forAnalysis.dta")

# Check if file exists
if (!file.exists(treatment_file)) {
  print("ERROR: Treatment data file not found!")
  print(paste("Looking for:", treatment_file))
  print("Please check the file path.")
  # Continue with readability analysis only
  df.final <- df.readability %>%
    rename(IDNumber = `Unique ID`)
} else {
  print("Treatment file found, reading...")
  
  # Try to read the file with error handling
  treatment_data <- tryCatch({
    read_dta(treatment_file)
  }, error = function(e) {
    print(paste("ERROR reading .dta file:", e$message))
    print("Continuing with readability analysis only...")
    return(NULL)
  })
  
  if (!is.null(treatment_data)) {
    print(paste("Treatment data rows:", nrow(treatment_data)))
    print("Treatment data columns:")
    print(colnames(treatment_data))
    
    # Check if required columns exist
    required_cols <- c("IDNumber", "treatment", "Gender", "Age")
    missing_cols <- required_cols[!required_cols %in% colnames(treatment_data)]
    
    if (length(missing_cols) > 0) {
      print(paste("WARNING: Missing columns in treatment data:", paste(missing_cols, collapse = ", ")))
      print("Available columns that might match:")
      print(colnames(treatment_data)[grepl("id|ID|treatment|gender|age", colnames(treatment_data), ignore.case = TRUE)])
    }
    
    # Select only the variables we need and prepare for merge
    available_cols <- intersect(required_cols, colnames(treatment_data))
    treatment_clean <- treatment_data %>%
      select(all_of(available_cols))
    
    print("=== CHECKING MERGE KEY ===")
    print("Unique ID in readability data (first 10):")
    print(head(df.readability$`Unique ID`, 10))
    
    if ("IDNumber" %in% colnames(treatment_clean)) {
      print("IDNumber in treatment data (first 10):")  
      print(head(treatment_clean$IDNumber, 10))
      
      # Merge the datasets (assuming Unique ID = IDNumber)
      # Rename Unique ID to IDNumber for easier merging
      df.final <- df.readability %>%
        rename(IDNumber = `Unique ID`) %>%
        left_join(treatment_clean, by = "IDNumber")
      
      print(paste("Merged data rows:", nrow(df.final)))
      if ("treatment" %in% colnames(df.final)) {
        print(paste("Rows with treatment data:", sum(!is.na(df.final$treatment))))
        
        # Create treatment labels
        df.final <- df.final %>%
          mutate(
            treatment_label = case_when(
              treatment == 0 ~ "No ChatGPT",
              treatment == 1 ~ "ChatGPT",
              TRUE ~ "Missing"
            ),
            treatment_label = factor(treatment_label, levels = c("No ChatGPT", "ChatGPT", "Missing"))
          )
        
        print("=== TREATMENT GROUP SUMMARY ===")
        print(table(df.final$treatment_label, useNA = "always"))
      } else {
        print("WARNING: treatment column not found after merge")
      }
    } else {
      print("ERROR: IDNumber column not found in treatment data")
      df.final <- df.readability %>% rename(IDNumber = `Unique ID`)
    }
  } else {
    print("Could not read treatment data, continuing with readability analysis only...")
    df.final <- df.readability %>% rename(IDNumber = `Unique ID`)
  }
}

# ========================================================================
# COLLAPSE DATA BY IDNUMBER (REMOVE DUPLICATES)
# ========================================================================

print("=== COLLAPSING DATA BY IDNUMBER ===")
print(paste("Rows before collapsing:", nrow(df.final)))

# Check for duplicates
duplicates_check <- df.final %>%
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
  
  df.collapsed <- df.final %>%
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
  
  # Replace df.final with collapsed version
  df.final <- df.collapsed
  
  print(paste("Rows after collapsing:", nrow(df.final)))
  print("Data successfully collapsed by IDNumber!")
  
} else {
  print("No duplicates found - data already unique by IDNumber")
}

# ========================================================================
# CREATE PLOTS (if treatment data available)
# ========================================================================

if ("treatment_label" %in% colnames(df.final) && sum(!is.na(df.final$treatment)) > 0) {
  print("=== CREATING PLOTS ===")
  
  # Plot 1: Flesch Reading Ease by Treatment
  p1 <- ggplot(df.final %>% filter(!is.na(treatment)), 
               aes(x = treatment_label, y = cl_flesch_ease, fill = treatment_label)) +
    geom_boxplot(alpha = 0.7) +
    geom_jitter(width = 0.2, alpha = 0.5) +
    labs(
      title = "Flesch Reading Ease Score by Treatment",
      subtitle = "Higher scores = easier to read",
      x = "Treatment Group",
      y = "Flesch Reading Ease Score (0-100)",
      fill = "Treatment"
    ) +
    theme_minimal() +
    scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB")) +
    theme(legend.position = "none")
  
  # Plot 2: Flesch-Kincaid Grade Level by Treatment  
  p2 <- ggplot(df.final %>% filter(!is.na(treatment)), 
               aes(x = treatment_label, y = cl_flesch_kincaid, fill = treatment_label)) +
    geom_boxplot(alpha = 0.7) +
    geom_jitter(width = 0.2, alpha = 0.5) +
    labs(
      title = "Flesch-Kincaid Grade Level by Treatment",
      subtitle = "Lower scores = easier to read",
      x = "Treatment Group", 
      y = "Flesch-Kincaid Grade Level",
      fill = "Treatment"
    ) +
    theme_minimal() +
    scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB")) +
    theme(legend.position = "none")
  
  # Plot 3: Density plots for both measures
  p3 <- df.final %>% 
    filter(!is.na(treatment)) %>%
    select(IDNumber, treatment_label, cl_flesch_ease, cl_flesch_kincaid) %>%
    tidyr::pivot_longer(cols = c(cl_flesch_ease, cl_flesch_kincaid), 
                        names_to = "measure", values_to = "score") %>%
    mutate(measure = case_when(
      measure == "cl_flesch_ease" ~ "Flesch Reading Ease",
      measure == "cl_flesch_kincaid" ~ "Flesch-Kincaid Grade Level"
    )) %>%
    ggplot(aes(x = score, fill = treatment_label)) +
    geom_density(alpha = 0.6) +
    facet_wrap(~measure, scales = "free") +
    labs(
      title = "Distribution of Readability Scores by Treatment",
      x = "Score",
      y = "Density",
      fill = "Treatment"
    ) +
    theme_minimal() +
    scale_fill_manual(values = c("No ChatGPT" = "#E74C3C", "ChatGPT" = "#3498DB"))
  
  # Save plots
  ggsave(file.path(figures_dir, "readability_boxplot_flesch_ease.pdf"), p1, width = 8, height = 6, dpi = 300)
  ggsave(file.path(figures_dir, "readability_boxplot_flesch_kincaid.pdf"), p2, width = 8, height = 6, dpi = 300)
  ggsave(file.path(figures_dir, "readability_density_plots.pdf"), p3, width = 12, height = 6, dpi = 300)
  
  # Print the plots
  print(p1)
  print(p2) 
  print(p3)
  
} else {
  print("=== SKIPPING PLOTS ===")
  print("Treatment data not available - cannot create treatment comparison plots")
  print("Creating basic readability distribution plot instead...")
  
  # Basic readability distribution plot without treatment comparison
  p_basic <- df.final %>%
    select(cl_flesch_ease, cl_flesch_kincaid) %>%
    tidyr::pivot_longer(cols = c(cl_flesch_ease, cl_flesch_kincaid), 
                        names_to = "measure", values_to = "score") %>%
    mutate(measure = case_when(
      measure == "cl_flesch_ease" ~ "Flesch Reading Ease",
      measure == "cl_flesch_kincaid" ~ "Flesch-Kincaid Grade Level"
    )) %>%
    ggplot(aes(x = score)) +
    geom_histogram(bins = 20, alpha = 0.7, fill = "#3498DB") +
    facet_wrap(~measure, scales = "free") +
    labs(
      title = "Distribution of Cover Letter Readability Scores",
      x = "Score",
      y = "Count"
    ) +
    theme_minimal()
  
  print(p_basic)
  
  ggsave(paste0(figures_dir, "readability_distribution_basic.pdf"), p_basic, width = 10, height = 6, dpi = 300)
}

# ========================================================================
# SAVE RESULTS (AFTER df.final IS CREATED!)
# ========================================================================


# Create directories if they don't exist
if (!dir.exists(tables_dir)) {
  dir.create(tables_dir, recursive = TRUE)
  print(paste("Created directory:", tables_dir))
}

if (!dir.exists(figures_dir)) {
  dir.create(figures_dir, recursive = TRUE)
  print(paste("Created directory:", figures_dir))
}

# Save the final dataset (with or without treatment information)
saveRDS(df.final, paste0(tables_dir, "cover_letter_readability_with_treatment.rds"))
write.csv(df.final, paste0(tables_dir, "cover_letter_readability_with_treatment.csv"), row.names = FALSE)
write_xlsx(df.final, paste0(tables_dir, "cover_letter_readability_with_treatment.xlsx"))

# ========================================================================
# STATISTICAL SUMMARY BY TREATMENT
# ========================================================================

if ("treatment_label" %in% colnames(df.final) && sum(!is.na(df.final$treatment)) > 0) {
  print("=== READABILITY BY TREATMENT GROUP ===")
  
  summary_stats <- df.final %>%
    filter(!is.na(treatment)) %>%
    group_by(treatment_label) %>%
    summarise(
      n = n(),
      flesch_ease_mean = mean(cl_flesch_ease, na.rm = TRUE),
      flesch_ease_sd = sd(cl_flesch_ease, na.rm = TRUE),
      flesch_ease_median = median(cl_flesch_ease, na.rm = TRUE),
      flesch_kincaid_mean = mean(cl_flesch_kincaid, na.rm = TRUE),
      flesch_kincaid_sd = sd(cl_flesch_kincaid, na.rm = TRUE),
      flesch_kincaid_median = median(cl_flesch_kincaid, na.rm = TRUE),
      .groups = 'drop'
    )
  
  print("Summary Statistics by Treatment:")
  print(summary_stats)
  
  # Simple t-tests
  print("=== T-TESTS ===")
  
  flesch_ease_test <- t.test(cl_flesch_ease ~ treatment_label, 
                             data = df.final %>% filter(!is.na(treatment)))
  print("Flesch Reading Ease t-test:")
  print(flesch_ease_test)
  
  flesch_kincaid_test <- t.test(cl_flesch_kincaid ~ treatment_label, 
                                data = df.final %>% filter(!is.na(treatment)))
  print("Flesch-Kincaid Grade Level t-test:")
  print(flesch_kincaid_test)
  
  # Create a clean t-test results table
  print("=== T-TEST RESULTS TABLE ===")
  
  # Calculate effect sizes (Cohen's d)
  cohens_d_ease <- abs(flesch_ease_test$estimate[1] - flesch_ease_test$estimate[2]) / 
    sqrt(((summary_stats$n[1]-1) * summary_stats$flesch_ease_sd[1]^2 + 
            (summary_stats$n[2]-1) * summary_stats$flesch_ease_sd[2]^2) / 
           (summary_stats$n[1] + summary_stats$n[2] - 2))
  
  cohens_d_kincaid <- abs(flesch_kincaid_test$estimate[1] - flesch_kincaid_test$estimate[2]) / 
    sqrt(((summary_stats$n[1]-1) * summary_stats$flesch_kincaid_sd[1]^2 + 
            (summary_stats$n[2]-1) * summary_stats$flesch_kincaid_sd[2]^2) / 
           (summary_stats$n[1] + summary_stats$n[2] - 2))
  
  # Create results table
  ttest_results <- data.frame(
    Measure = c("Flesch Reading Ease", "Flesch-Kincaid Grade Level"),
    No_ChatGPT_Mean = c(round(flesch_ease_test$estimate[1], 2), round(flesch_kincaid_test$estimate[1], 2)),
    ChatGPT_Mean = c(round(flesch_ease_test$estimate[2], 2), round(flesch_kincaid_test$estimate[2], 2)),
    Difference = c(round(flesch_ease_test$estimate[2] - flesch_ease_test$estimate[1], 2), 
                   round(flesch_kincaid_test$estimate[2] - flesch_kincaid_test$estimate[1], 2)),
    t_statistic = c(round(flesch_ease_test$statistic, 3), round(flesch_kincaid_test$statistic, 3)),
    p_value = c(round(flesch_ease_test$p.value, 4), round(flesch_kincaid_test$p.value, 4)),
    Cohens_d = c(round(cohens_d_ease, 3), round(cohens_d_kincaid, 3)),
    Significant = c(ifelse(flesch_ease_test$p.value < 0.05, "Yes", "No"),
                    ifelse(flesch_kincaid_test$p.value < 0.05, "Yes", "No")),
    Effect_Size = c(ifelse(cohens_d_ease < 0.2, "Negligible",
                           ifelse(cohens_d_ease < 0.5, "Small", 
                                  ifelse(cohens_d_ease < 0.8, "Medium", "Large"))),
                    ifelse(cohens_d_kincaid < 0.2, "Negligible",
                           ifelse(cohens_d_kincaid < 0.5, "Small", 
                                  ifelse(cohens_d_kincaid < 0.8, "Medium", "Large"))))
  )
  
  print("READABILITY T-TEST RESULTS:")
  print(ttest_results)
  
  # Save the t-test results table
  write.csv(ttest_results, paste0(tables_dir, "readability_ttest_results.csv"), row.names = FALSE)
  write_xlsx(ttest_results, paste0(tables_dir, "readability_ttest_results.xlsx"))
  
  print("=== FILES SAVED (WITH TREATMENT DATA) ===")
  print(paste0("1. ", tables_dir, "cover_letter_readability_with_treatment.rds (for R)"))
  print(paste0("2. ", tables_dir, "cover_letter_readability_with_treatment.csv (for general use)"))
  print(paste0("3. ", tables_dir, "cover_letter_readability_with_treatment.xlsx (Excel format)"))
  print(paste0("4. ", figures_dir, "readability_boxplot_flesch_ease.pdf"))
  print(paste0("5. ", figures_dir, "readability_boxplot_flesch_kincaid.pdf"))
  print(paste0("6. ", figures_dir, "readability_density_plots.pdf"))
  print(paste0("7. ", tables_dir, "readability_ttest_results.csv (t-test results table)"))
  print(paste0("8. ", tables_dir, "readability_ttest_results.xlsx (t-test results table)"))
  
} else {
  print("=== BASIC READABILITY SUMMARY ===")
  
  basic_stats <- df.final %>%
    summarise(
      n = n(),
      flesch_ease_mean = mean(cl_flesch_ease, na.rm = TRUE),
      flesch_ease_sd = sd(cl_flesch_ease, na.rm = TRUE),
      flesch_ease_median = median(cl_flesch_ease, na.rm = TRUE),
      flesch_kincaid_mean = mean(cl_flesch_kincaid, na.rm = TRUE),
      flesch_kincaid_sd = sd(cl_flesch_kincaid, na.rm = TRUE),
      flesch_kincaid_median = median(cl_flesch_kincaid, na.rm = TRUE)
    )
  
  print("Overall Readability Statistics:")
  print(basic_stats)
  
  print("=== FILES SAVED (READABILITY ONLY) ===")
  print(paste0("1. ", tables_dir, "cover_letter_readability_with_treatment.rds (for R)"))
  print(paste0("2. ", tables_dir, "cover_letter_readability_with_treatment.csv (for general use)"))
  print(paste0("3. ", tables_dir, "cover_letter_readability_with_treatment.xlsx (Excel format)"))
  print(paste0("4. ", figures_dir, "readability_distribution_basic.pdf"))
}

# Display first few rows to verify
print("=== SAMPLE OUTPUT ===")
print(df.final %>% 
        select(IDNumber, Firm, cl_flesch_ease, cl_flesch_kincaid) %>% 
        head(5))

# Show interpretation guide
cat("\n=== INTERPRETATION GUIDE ===\n")
cat("Flesch Reading Ease Score:\n")
cat("90-100: Very Easy (5th grade)\n")
cat("80-89:  Easy (6th grade)\n") 
cat("70-79:  Fairly Easy (7th grade)\n")
cat("60-69:  Standard (8th-9th grade)\n")
cat("50-59:  Fairly Difficult (10th-12th grade)\n")
cat("30-49:  Difficult (college level)\n")
cat("0-29:   Very Difficult (graduate level)\n\n")

cat("Flesch-Kincaid Grade Level:\n")
cat("Lower numbers = easier to read\n")
cat("Corresponds roughly to US school grade levels\n\n")