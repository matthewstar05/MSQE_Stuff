# ECON 5021 Replication Project

Paper: Abbas Nejad, Musillo, Wicker and Zaccaria, "Labor Market Signals: The Role of Large Language Models," *Journal of Labor Economics* (2026). Replication package: <https://doi.org/10.7910/DVN/LPIREO>.

## Part 2: Replication Presentation

**Due Sun Dec 6, 2026, 11:59 PM** (Canvas: Dec 7, 07:59 UTC). Full prompt: [Replication_Presentation_Prompt.html](Replication_Presentation_Prompt.html). Proposal: [Replication_Proposal_LLM_Labor_Market_Signals.docx](Replication_Proposal_LLM_Labor_Market_Signals.docx).

Submit on Canvas:

1. **Presentation:** a PDF with exactly three slides (Research Question, Regression Model, Replication Results). The talk is exactly 5 minutes plus 3 minutes of questions, delivered without notes.
2. **R code:** one R script that produces the summary statistics (Online Appendix Table A1) and the regression estimates (Table 1, columns 1–6).
3. **Practice presentations:** a comment on the assignment naming the two classmates whose practice talks you watched, with the date and time of each.

Also prepare one informed econometric question for the classmate's paper you are assigned to review.

## Where the replication code and data live

The R replication is its own Git repository, nested under ECON 5560 and git-ignored by MSQE_Stuff:

[`../../SS1-ECON5560-AppliedEconProj1/Replication-Project/llm-labor-signals-replication/`](../../SS1-ECON5560-AppliedEconProj1/Replication-Project/llm-labor-signals-replication/) (remote: `github.com/matthewstar05/llm-labor-signals-replication`)

- `run_all.R` runs the pipeline. `R/02_tableA1_balance.R` builds Table A1 and `R/03_table1_ols.R` builds Table 1.
- Results: `outputs/tables/tableA1_balance.md` and `outputs/tables/table1_ols.md`.
- The authors' original package (Stata code and `.dta` data) is in `original_package/`. The paper PDF is in `paper/`.
