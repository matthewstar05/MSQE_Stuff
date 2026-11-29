# Replication in R: "Labor Market Signals: The Role of Large Language Models"

Abbas Nejad, Kian, Giuseppe Musillo, Till Wicker, and Niccolò Zaccaria. 2026. "Labor Market Signals: The Role of Large Language Models." *Journal of Labor Economics*, published online October 2026. https://doi.org/10.1086/744669

Replication package: Harvard Dataverse, https://doi.org/10.7910/DVN/LPIREO (Stata for the tables, MATLAB for the structural model). This replication is written entirely in **R**.

Paper PDF: [`paper/`](paper/) has the open working-paper version (CentER Discussion Paper 2025-003). Table 1 and Table A1 in it match the published numbers. See [`paper/README.md`](paper/README.md) for how its appendix numbering differs.

## Research question

The paper estimates the effect of **job applicants' access to ChatGPT** on **the quality of their cover letters and how recruiters rate them**. If anyone can produce a polished cover letter for free, does the letter still signal applicant quality? In Experiment 1, 137 Dutch university students were randomly given ChatGPT access (or not) while writing a cover letter for a real job posting. Two recruiters from the hiring firm scored each letter.

## Replication targets and status

This is the initial version of the repository. Both proposal targets reproduce exactly at the paper's printed precision.

| Target | What it is | Status |
| --- | --- | --- |
| **Online Appendix Table A1**, all columns | Balance table: applicant demographics by control vs. ChatGPT group, with F-tests and pairwise t-tests | **88/88 cells match** |
| **Table 1**, columns (1)–(6) | OLS: standardized recruiter scores on the ChatGPT dummy + controls, recruiter×firm and school FE, SEs clustered by applicant | **18/18 cells match** (coefficient, SE, N) |
| Experiment 1 cleaning | R port of `01_cleaning_dataset.do`, rebuilt from the raw `.dta` files | **42/42 variables match** the authors' `FinalData_forAnalysis.dta` |

### Table 1, columns (1)–(6)

| | (1) Overall | (2) Layout | (3) Intro | (4) Experience | (5) Motivation | (6) Closing |
|:--|:--:|:--:|:--:|:--:|:--:|:--:|
| ChatGPT treatment (R) | 0.222\* | 0.161 | 0.253\*\* | 0.075 | 0.150 | 0.281\*\* |
| | (0.117) | (0.145) | (0.119) | (0.112) | (0.115) | (0.113) |
| Published | 0.222\* (0.117) | 0.161 (0.145) | 0.253\*\* (0.119) | 0.075 (0.112) | 0.150 (0.115) | 0.281\*\* (0.113) |
| Observations | 274 | 274 | 274 | 274 | 274 | 274 |

Outcomes are standardized using the control group's mean and SD. Controls: CV score, GPA, MSc, age, gender. \* p<0.10, \*\* p<0.05, \*\*\* p<0.01. Every replicated cell, with the published value next to it, is in `outputs/checks/`.

The headline result: ChatGPT access raises the overall cover-letter score by **0.22 SD** (SE 0.117, p < 0.10). The gains are concentrated in the introduction and closing sections.

## How to run

You need R ≥ 4.3 (verified on R 4.6.1, macOS). From the repository root:

```bash
Rscript install_packages.R                 # one time: haven, dplyr, fixest, readxl, knitr
mkdir -p logs
Rscript run_all.R > logs/run_log.txt 2>&1  # about 2 seconds
```

`run_all.R` runs each step in a fresh R process and stops with an error if the rebuilt data or any replicated cell differs from the published value. It never downloads data or installs packages. Paths are resolved relative to the scripts, so nothing needs editing. The last lines of `logs/run_log.txt` and `logs/session_info.txt` record the R and package versions.

| Step | Script | Output |
| --- | --- | --- |
| 1 | `R/01_build_experiment1.R` | `data/derived/experiment1_analysis.rds` (git-ignored, rebuilt each run); `outputs/checks/experiment1_rebuild_vs_authors.csv` |
| 2 | `R/02_tableA1_balance.R` | `outputs/tables/tableA1_balance.{csv,md}`; `outputs/checks/tableA1_vs_published.csv` |
| 3 | `R/03_table1_ols.R` | `outputs/tables/table1_ols.{csv,md}`; `outputs/checks/table1_vs_published.csv`, `table1_control_mean_row.csv` |

`R/_common.R` holds the shared paths and helpers. The published comparison values are not typed in by hand: they are parsed from the authors' own `Output/1_Main_Paper/Table1.tex` and `Output/2_Appendix/TableA1.xlsx`.

## Repository layout

```
run_all.R                  master script
install_packages.R         one-time package install
R/                         replication code (R)
paper/                     the paper (open working-paper PDF) and a note on versions
original_package/          the authors' replication package, unchanged (see DATA_SOURCE.md)
original_package_SHA256.txt  checksums of every file in original_package/
outputs/tables/            replicated tables (CSV + Markdown)
outputs/checks/            replicated vs. published, cell by cell
logs/                      run log and session info from the last verified run
DATA_SOURCE.md             provenance, license, files left out, withheld data
```

## Translation notes (Stata → R)

- **`reghdfe ... absorb(firm_num#recruiter school) vce(cluster IDNumber)`** becomes `fixest::feols(y ~ treatment + controls | firm_num^recruiter_num + school, cluster = ~IDNumber, fixef.rm = "singleton")`. Stata accepts `recruiter` as an abbreviation of the variable `recruiter_num`. There is no separate `recruiter` variable. fixest's default small-sample correction and t(G−1) inference match reghdfe's, so the SEs agree to all printed digits.
- **`gender` and `msc` enter as numeric codes.** They come from Stata's `encode` (alphabetical: gender 1 = Female, 2 = Male, 3 = Non-binary; msc 1 = BSc, 2 = MSc) and are used as continuous regressors, not as factors. The R code reproduces this coding with `stata_encode()` so the estimates match. Table A1 subtracts 1 from `msc` to make it a 0/1 dummy.
- **iebaltab's pairwise test** is an OLS regression of the variable on the treatment dummy with classical SEs. With two groups, its F-test is the same test (F = t²), so those two p-value columns are identical in the published table too.
- **`highchance`** is `Likelihood_Interview > 3`. Stata treats missing as +∞, so a missing likelihood would count as 1. The R port copies that rule explicitly. No evaluation in Experiment 1 has a missing likelihood, so it has no effect here.
- **Stata floats.** The authors' generated variables are stored as single precision. The rebuild check allows differences below 10⁻⁵, and the largest observed difference is about 10⁻⁷.

## Discrepancy found: the published "Control Group Mean" row is shifted

The coefficients, SEs, and N in Table 1 match exactly, but the published **Control Group Mean** row does not describe its own column. In the authors' loop, `estadd scalar ControlGroupMean` runs *before* each column's model is estimated. Each mean is therefore attached to the previous column's stored results. That is why column (6), whose outcome is a standardized score with a control mean of 0, shows **2.799**: that is the control mean of `Likelihood_Interview`, the outcome in column (7). Column (7) in turn shows **0.278**, the control mean of `highchance`, the column (8) outcome. `outputs/checks/table1_control_mean_row.csv` documents this. It is a labeling problem only and does not affect any estimate.

## Roadmap (next steps)

- [ ] Table 1 columns (7)–(8): ordered logit and logit for interview likelihood (`MASS::polr` / `glm` with clustered SEs). These are not OLS, so they fall outside the proposal's scope.
- [ ] Table A15 (Table 1 without clustered SEs) and Table A8 (bootstrap) as robustness checks of the main result.
- [ ] Extension: relate cover-letter quality to ChatGPT usage intensity using `Num_of_ChatGPT_prompts.dta`.
- [ ] Experiment 2 (Table 3): how recruiters' knowledge of ChatGPT use changes their evaluations.
- [ ] Presentation figures (coefficient plot of Table 1).

## AI assistance

This initial version was set up with an AI coding assistant (Claude Code), which wrote the R port of the Stata code and the comparison checks. Every reported number is regenerated by `run_all.R` and checked against the authors' published output.
