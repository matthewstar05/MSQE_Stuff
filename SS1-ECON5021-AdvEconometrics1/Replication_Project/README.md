# ECON 5021 Replication Project

Paper: Abbas Nejad, Musillo, Wicker and Zaccaria, "Labor Market Signals: The Role of Large Language Models," *Journal of Labor Economics* (2026). Replication package: <https://doi.org/10.7910/DVN/LPIREO>.

## Part 2: Replication Presentation

**Due Sun Dec 6, 2026, 11:59 PM** (Canvas: Dec 7, 07:59 UTC). Full prompt: [Replication_Presentation_Prompt.html](Replication_Presentation_Prompt.html). Proposal: [Replication_Proposal_LLM_Labor_Market_Signals.docx](Replication_Proposal_LLM_Labor_Market_Signals.docx).

Submit on Canvas:

1. **Presentation:** a PDF with exactly three slides (Research Question, Regression Model, Replication Results). The talk is exactly 5 minutes plus 3 minutes of questions, delivered without notes.
2. **R code:** one R script that produces the summary statistics (Online Appendix Table A1) and the regression estimates (Table 1, columns 1–6).
3. **Practice presentations:** a comment on the assignment naming the two classmates whose practice talks you watched, with the date and time of each.

The [three-slide PDF](ECON5021_Replication_Slides.pdf) and [single R script](ECON5021_Replication.R) are the submission files. Use the [editable PowerPoint](ECON5021_Replication_Slides.pptx) to revise the slides and export an updated PDF if needed.

Also prepare one informed econometric question for the classmate's paper you are assigned to review.

## Replication code and data

[`llm-labor-signals-replication/`](llm-labor-signals-replication/) is a git subtree of the private repo `github.com/matthewstar05/llm-labor-signals-replication` (remote `llm5021`).

- `run_all.R` runs the pipeline. `R/02_tableA1_balance.R` builds Table A1 and `R/03_table1_ols.R` builds Table 1.
- Results: `outputs/tables/tableA1_balance.md` and `outputs/tables/table1_ols.md`. Table 1 column (1) reproduces the paper: 0.222 (SE 0.117), N = 274.
- The authors' original package (Stata code and `.dta` data) is in `original_package/`. The paper PDF is in `paper/`.
- Sync with the private repo only when asked: `git llm5021-pull` / `git llm5021-push`.
