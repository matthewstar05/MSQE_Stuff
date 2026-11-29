# One-time setup: installs the CRAN packages the pipeline uses.
# run_all.R does not call this file.
pkgs <- c("haven", "dplyr", "fixest", "readxl", "knitr")
missing <- pkgs[!vapply(pkgs, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) install.packages(missing, repos = "https://cloud.r-project.org")
for (p in pkgs) cat(sprintf("%-8s %s\n", p, as.character(packageVersion(p))))
