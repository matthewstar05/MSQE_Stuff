# Master script: runs every replication step in a fresh R process, stops on the
# first failure, and records the R session at the end.
#
#   Rscript run_all.R > logs/run_log.txt 2>&1
#
# The steps never download data or install packages. Install the packages once
# with `Rscript install_packages.R`.

args <- commandArgs(trailingOnly = FALSE)
file_arg <- sub("^--file=", "", args[grepl("^--file=", args)])
root <- if (length(file_arg) == 1) normalizePath(dirname(file_arg)) else normalizePath(getwd())

steps <- c(
  "R/01_build_experiment1.R",  # raw .dta -> analysis data, checked against authors' final data
  "R/02_tableA1_balance.R",    # Online Appendix Table A1 (summary statistics / balance)
  "R/03_table1_ols.R"          # Table 1 columns (1)-(6) (main OLS result)
)

rscript <- file.path(R.home("bin"), "Rscript")
t0 <- proc.time()[["elapsed"]]
for (s in steps) {
  cat(sprintf("\n===== %s =====\n", s))
  status <- system2(rscript, file.path(root, s))
  if (!identical(status, 0L)) stop(sprintf("Step failed: %s (exit status %s)", s, status))
}
elapsed <- proc.time()[["elapsed"]] - t0

checks <- list.files(file.path(root, "outputs", "checks"), pattern = "_vs_published\\.csv$",
                     full.names = TRUE)
cat("\n===== SUMMARY =====\n")
for (f in checks) {
  x <- utils::read.csv(f)
  cat(sprintf("%-28s %3d/%3d cells match\n", basename(f), sum(x$match), nrow(x)))
}
rebuild <- utils::read.csv(file.path(root, "outputs", "checks", "experiment1_rebuild_vs_authors.csv"))
cat(sprintf("%-28s %3d/%3d variables match\n", "experiment1_rebuild", sum(rebuild$match), nrow(rebuild)))
cat(sprintf("Elapsed: %.1f seconds\n", elapsed))

pkgs <- c("haven", "dplyr", "fixest", "readxl", "knitr")
dir.create(file.path(root, "logs"), showWarnings = FALSE)
info <- c(
  sprintf("Completed: %s", format(Sys.time(), "%Y-%m-%d %H:%M:%S %Z")),
  sprintf("R: %s", R.version.string),
  sprintf("Platform: %s", R.version$platform),
  sprintf("OS: %s", utils::sessionInfo()$running),
  sprintf("%s: %s", pkgs, vapply(pkgs, function(p) as.character(utils::packageVersion(p)), ""))
)
writeLines(info, file.path(root, "logs", "session_info.txt"))
cat("\n", paste(info, collapse = "\n"), "\n", sep = "")
