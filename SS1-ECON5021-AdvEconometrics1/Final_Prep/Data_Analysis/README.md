# ECON 5021 Final Data Analysis (Consolidated Part A + Part C)

Unified 35-question data-analysis hub combining **Part A** (Unit 3: Time Series & LRM Extensions, Q1–15, 30 min) from [../Exam3_Unit3/](../Exam3_Unit3/) and **Part C** (Unit 4: Maximum Likelihood Estimation, Q16–35, 75 min) from [../Exam4_Unit4/](../Exam4_Unit4/). Built to simulate the full computer-based portion of the final exam under one roof, alongside a consolidated R study guide.

- **Source samples:**
  - Part A (Q1–15): `Exercises/Unit 3 Data Analysis Sample v1.pdf` (`26121300001`, Dec 13, 2026) — see [../Practice/Unit3_Sample_Worked_Solutions.md](../Practice/Unit3_Sample_Worked_Solutions.md)
  - Part C (Q16–35): `Exercises/Unit 4 Data Analysis Sample v1.pdf` (`26121400001`, updated Dec 15, 2026, 20 MCQ) — see [../Practice/Unit4_Sample_Worked_Solutions.md](../Practice/Unit4_Sample_Worked_Solutions.md)
- **Extra Unit 3+4 format drill (19Q):** [../Exam_Final_19Q/](../Exam_Final_19Q/) (covers Q1–11 + beta-like density with swapped parameter + exponential; omits housing starts, ARCH(1), and mixtures).
- **Part B (time-series short answers, 25 min):** [../Proofs/ECON5021_Final_Proofs_Questions.pdf](../Proofs/ECON5021_Final_Proofs_Questions.pdf) and [../Proofs/ECON5021_Final_Proofs_Key.pdf](../Proofs/ECON5021_Final_Proofs_Key.pdf).

## Files

| File | Contents |
| --- | --- |
| `ECON5021_Final_DA_StudyGuide.pdf` | 4-page consolidated R study guide: Q1–35 lookup map, Part A & Part C master skeletons, `dplyr::lag` / `optim` Hessian / mixture-degeneracy traps, and Lectures 18–20 extras |
| `ECON5021_Final_DA_Original.pdf` | Full 35-question consolidated practice exam (Original Part A + Original Part C) |
| `ECON5021_Final_DA_Original_Key.pdf` | Same PDF with the correct MCQ choice highlighted in green |
| `ECON5021_Final_DA_Practice{A,B,C}.pdf` | Three self-made full 35-question consolidated practice exams (same structure, different datasets/tickers/parameters) |
| `ECON5021_Final_DA_Practice{A,B,C}_Key.pdf` | Highlighted keys for Practice A, B, and C |
| `practice_final_da_mcq_{original,A,B,C}.r` | 35-question R worksheets with commented prompts, answer choices, and blank lines |
| `practice_final_da_frq_{original,A,B,C}.r` | Same 35-question R worksheets without choices (hardest drill: code from scratch) |
| `practice_final_da_solutions_{original,A,B,C}.r` | End-to-end runnable R solution keys for all 35 questions (`MCQ Part A` + `MCQ Part C` answers at top) |
| `build_consolidated_da.py` | Generator script syncing `Data_Analysis/` from `../Exam3_Unit3/` and `../Exam4_Unit4/` |
| `tex/` | LaTeX sources (compile any `.tex` file from `tex/` via `tectonic --outdir .. <file>.tex`) |

> **Runtime notes:** All four solution scripts require internet access to FRED (Q8–15, using the course `fredr` key preloaded at line 3) and Yahoo Finance (Q16–20 and Q30–35). Because Yahoo Finance can revise historical adjusted closes and FRED can revise macro series, the last rounded digit can occasionally shift slightly. Always ensure `library(dplyr)` is attached before calling `lag(returns)` in Q16–20 (`stats::lag` does not shift plain numeric vectors).

## Consolidated Answer Keys (Q1–35)

The keys below were computed in R on this Mac (no official instructor keys were posted on Canvas).

### Part A: Unit 3 (Q1–15)

| Version | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | d | d | e | e | c | c | c | c | e | c | a | e | e | c | e |
| A | d | c | e | c | d | a | b | a | e | b | d | a | b | e | d |
| B | c | e | e | b | d | e | e | d | a | b | d | c | e | e | a |
| C | a | b | e | e | b | c | e | d | c | a | d | d | e | a | e |

### Part C: Unit 4 (Q16–35, mapped from Exam4 Q1–20)

| Version | 16 | 17 | 18 | 19 | 20 | 21 | 22 | 23 | 24 | 25 | 26 | 27 | 28 | 29 | 30 | 31 | 32 | 33 | 34 | 35 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | d | e | b | e | c | e | c | b | d | d | d | b | e | e | d | e | c | e | b | e |
| A | c | d | a | e | b | c | b | a | e | c | b | d | e | c | a | d | a | c | e | e |
| B | e | b | d | c | a | c | d | e | a | e | a | c | b | e | d | b | e | c | d | e |
| C | a | c | e | b | d | d | e | c | d | a | d | e | a | c | e | c | b | d | e | e |

## Variant Summary

| Variant | Part A (Q1–15) | Part C (Q16–35) |
| --- | --- | --- |
| **Original** | `k401ksubs` (full); `jtrain` FE; `FPIC1` (`h0=1.37`); `HOUST`/`PERMIT` | `AAPL` ARCH(1); half-normal ($n=6, \theta_0=3.6$); exp ($n=5, \lambda_0=0.89, H_0:\lambda=1.5$); `XLE` mix ($N(-0.677, 2.85^2)$) |
| **A** | `k401ksubs` (`age >= 35`); `jtrain` reduced FE; `PNFIC1` (`h0=1.45`); `HOUSTMW`/`PERMITMW` | `MSFT` ARCH(1); half-normal ($n=6, \theta_0=2.9$); exp ($n=6, \lambda_0=0.75, H_0:\lambda=1.2$); `XLF` mix ($N(-0.5, 2.0^2)$) |
| **B** | `wage1` (HC0 `educ`); `wagepan` worker FE; `UNRATE` (`h0=20`); `HSN1F`/`PERMIT1` | `JPM` ARCH(1); half-normal ($n=7, \theta_0=4.4$); exp ($n=4, \lambda_0=1.10, H_0:\lambda=0.9$); `XLK` mix ($N(-0.8, 3.0^2)$) |
| **C** | `k401ksubs` (`fsize`, HC0 `inc`); `crime4` county FE; `FPIC1` (`2007–19`); `HOUSTS`/`PERMITS` | `NVDA` ARCH(1); half-normal ($n=5, \theta_0=2.6$); exp ($n=7, \lambda_0=1.30, H_0:\lambda=2.0$); `SPY` mix ($N(-0.4, 1.8^2)$) |
