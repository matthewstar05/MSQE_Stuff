# Shared paths and helpers. Every analysis script sources this file first.
# Paths are resolved from this file's location, so scripts run from any
# working directory with `Rscript R/<script>.R`. In an interactive session,
# set the working directory to the repository root before sourcing.

suppressPackageStartupMessages({
  library(haven)
  library(dplyr)
})

find_root <- function() {
  args <- commandArgs(trailingOnly = FALSE)
  file_arg <- sub("^--file=", "", args[grepl("^--file=", args)])
  if (length(file_arg) == 1) {
    return(normalizePath(file.path(dirname(file_arg), "..")))
  }
  normalizePath(getwd())
}

ROOT      <- find_root()
ORIG      <- file.path(ROOT, "original_package")
ORIG_DATA <- file.path(ORIG, "Data", "Experiment_1")
DERIVED   <- file.path(ROOT, "data", "derived")
OUT_TAB   <- file.path(ROOT, "outputs", "tables")
OUT_CHK   <- file.path(ROOT, "outputs", "checks")
for (d in c(DERIVED, OUT_TAB, OUT_CHK)) dir.create(d, recursive = TRUE, showWarnings = FALSE)

ANALYSIS_RDS <- file.path(DERIVED, "experiment1_analysis.rds")

# Stata's `encode`: integer codes 1..K in sorted (byte-order) order of the
# non-empty strings present in the data; "" becomes missing.
stata_encode <- function(x) {
  x[x == ""] <- NA
  match(x, sort(unique(x[!is.na(x)]), method = "radix"))
}

# Significance stars with the paper's thresholds (* 0.10, ** 0.05, *** 0.01).
stars <- function(p) {
  ifelse(p < 0.01, "***", ifelse(p < 0.05, "**", ifelse(p < 0.10, "*", "")))
}

# Compare replicated numbers with the published ones at the printed precision.
# A cell matches when both round to the same value at `digits` decimals.
compare_cells <- function(df, digits = 3) {
  df$replicated_rounded <- round(df$replicated, digits)
  df$abs_diff <- abs(df$replicated_rounded - df$published)
  df$match <- df$abs_diff < 10^(-digits) / 2
  df
}

rel <- function(path) sub(paste0("^", ROOT, "/"), "", normalizePath(path, mustWork = FALSE))

# Format to 3 decimals without printing "-0.000" for values that round to zero.
fmt3 <- function(x) formatC(round(x, 3) + 0, format = "f", digits = 3)

write_check <- function(df, name) {
  path <- file.path(OUT_CHK, paste0(name, ".csv"))
  utils::write.csv(df, path, row.names = FALSE)
  n_ok <- sum(df$match)
  cat(sprintf("[%s] %d/%d published cells reproduced at printed precision -> %s\n",
              name, n_ok, nrow(df), rel(path)))
  invisible(n_ok == nrow(df))
}
