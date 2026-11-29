# ============================================================================
# Streamlined Cover Letter Analysis in R (Final Version)
# ============================================================================

# === FILE PATHS ===
# Determine script location
get_script_dir <- function() {
  args <- commandArgs(trailingOnly = FALSE)
  file_arg <- grep("^--file=", args, value = TRUE)
  if (length(file_arg) > 0) {
    return(normalizePath(dirname(sub("^--file=", "", file_arg)), winslash = "/"))
  }
  # Fallback for source()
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
input_conversations <- file.path(base_dir, "Data", "Experiment_1", "2_Final", "conversations_analyzed_final.xlsx")
input_grades <- file.path(base_dir, "Data", "Experiment_1", "2_Final", "FinalData_forAnalysis.dta")
output_dir <- file.path(base_dir, "Data", "Experiment_1", "4_GPTevals")

# === LIBRARIES ===
library(readxl)
library(haven)
library(dplyr)
library(ggplot2)
library(tidyr)
library(stringr)
library(gridExtra)
library(viridis)

theme_set(theme_minimal() + 
            theme(text = element_text(size = 12),
                  axis.text.x = element_text(angle = 45, hjust = 1)))

# === LOAD DATA ===
df <- read_excel(input_conversations)

if (file.exists(input_grades)) {
  grades_df <- read_dta(input_grades)
  grades_avg <- grades_df %>%
    group_by(IDNumber) %>%
    summarise(
      Layout_CL = mean(Layout_CL, na.rm = TRUE),
      Intro_CL = mean(Intro_CL, na.rm = TRUE),
      Experience_CL = mean(Experience_CL, na.rm = TRUE),
      Motivation_CL = mean(Motivation_CL, na.rm = TRUE),
      Closing_CL = mean(Closing_CL, na.rm = TRUE),
      CLTotal = mean(CLTotal, na.rm = TRUE),
      CVTotal = mean(CVTotal, na.rm = TRUE),
      treatment = first(treatment),
      .groups = 'drop'
    )
  df <- df %>% left_join(grades_avg, by = "IDNumber")
  cat("Data merged. Students with grades:", sum(!is.na(df$CLTotal)), "\n")
} else {
  cat("Grades file not found.\n")
}

# === FILTER OUT MISSING CV SCORES ===
if ("CVTotal" %in% names(df) && sum(!is.na(df$CVTotal)) > 0) {
  df <- df %>%
    filter(!is.na(CVTotal)) %>%
    mutate(cv_quality = ifelse(CVTotal > median(CVTotal, na.rm = TRUE), "High CV", "Low CV"))
}

# === SECTION USAGE DISTRIBUTION (P1) ===
sections <- c("Layout", "Introduction", "Motivation", "Experience", "Conclusion", "Generic")

section_data <- df %>%
  select(ends_with("_usage_type")) %>%
  rename_with(~gsub("_usage_type", "", .), ends_with("_usage_type")) %>%
  pivot_longer(everything(), names_to = "section", values_to = "usage_type") %>%
  mutate(section = str_to_title(section)) %>%
  filter(section %in% sections) %>%
  count(section, usage_type) %>%
  group_by(section) %>%
  mutate(percentage = n / sum(n) * 100) %>%
  mutate(
    section = factor(section, levels = sections)
  )

p1 <- ggplot(section_data, aes(x = section, y = percentage, fill = usage_type)) +
  geom_col(position = "dodge") +
  scale_fill_viridis_d(name = "Usage Type", labels = str_to_title) +
  labs(x = "Cover Letter Section", y = "Percentage") +
  geom_text(aes(label = paste0(round(percentage, 1), "%")),
            position = position_dodge(width = 0.9), vjust = -0.5, size = 3)

# === META-CATEGORY ENGAGEMENT (P8) ===
meta_categories <- c("company_research", "general_strategy", "formatting", "revision_requests")

meta_data <- df %>%
  select(ends_with("_engaged")) %>%
  rename_with(~gsub("_engaged", "", .), ends_with("_engaged")) %>%
  pivot_longer(everything(), names_to = "category", values_to = "engaged") %>%
  filter(category %in% meta_categories) %>%
  group_by(category) %>%
  summarise(engagement_rate = mean(engaged, na.rm = TRUE) * 100) %>%
  mutate(category = str_to_title(category))

p8 <- ggplot(meta_data, aes(x = reorder(category, engagement_rate), y = engagement_rate)) +
  geom_col(fill = "steelblue", alpha = 0.7) +
  labs(x = "Category", y = "Engagement Rate (%)") +
  coord_flip() +
  geom_text(aes(label = paste0(round(engagement_rate, 1), "%")), hjust = -0.1)

# === USER MESSAGE DISTRIBUTION (P_MESSAGES) ===
if ("total_user_messages" %in% names(df)) {
  p_messages <- ggplot(df, aes(x = total_user_messages)) +
    geom_histogram(bins = 15, fill = "steelblue", alpha = 0.7, color = "white") +
    labs(x = "Number Of User Messages", y = "Count")
} else {
  p_messages <- ggplot() + labs(subtitle = "Message count data not available")
}

# === EXPORT FIGURES ===
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)

ggsave(file.path(output_dir, "section_distribution.pdf"), p1, width = 10, height = 6)
ggsave(file.path(output_dir, "meta_category_engagement.pdf"), p8, width = 8, height = 6)
ggsave(file.path(output_dir, "engagement.pdf"), p_messages, width = 8, height = 6)

# === DISPLAY ===
print(p1)
print(p8)
print(p_messages)
