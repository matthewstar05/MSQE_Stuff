# ECON 5021 Unit 4 Data Analysis practice (Part C of the final)

Built in the same layout as `../Exam3_Unit3/`: `practice_exam4_mcq_*`, `practice_exam4_frq_*` and
`practice_solutions_*` for the original and the variants A, B, C. Source: the instructor's
`../../Exercises/Unit 4 Data Analysis Sample v1.pdf` (exam ID 26121400001, 13 questions, added to the
Canvas Unit 4 module on Dec 14, 2026).

| File | Contents |
| --- | --- |
| `practice_exam4_mcq_original.r` | The sample, transcribed: each question as comments with all answer choices, blank lines to work in, data-loading code in comments |
| `practice_exam4_frq_original.r` | The same questions without the answer choices |
| `practice_solutions_original.r` | Solution key: runs end to end, prints each answer, letter in the comment |
| `practice_exam4_mcq_{A,B,C}.r`, `practice_exam4_frq_{A,B,C}.r` | Self-made variants with the same 13 question formats and different data and answers |
| `practice_solutions_{A,B,C}.r` | Keys for the variants |
| `DA_Original.pdf`, `DA_Practice{A,B,C}.pdf` | Printable exam-style PDFs (same style as `../Exam3_Unit3/`) |
| `DA_Original_Key.pdf`, `DA_Practice{A,B,C}_Key.pdf` | The same PDFs with the correct option highlighted |
| `tex/` | LaTeX sources (`tectonic tex/DA_PracticeA.tex`, run from `tex/`) |

The keys are the assistant's, not the instructor's: no official key was posted for the sample.
Questions 1-5 download prices from Yahoo Finance, so the keys need internet access. Yahoo can revise
adjusted prices, which can move the last digit.

## Question sequence (same in every version)
1-5 ARCH(1) by MLE on daily stock returns from Yahoo Finance (`quantmod`, data built as in the sample):
average return; MLE of alpha; unconditional variance omega/(1 - alpha); day with the highest conditional
volatility; next-day conditional sd forecast.
6-8 Density f(x|theta) = (theta x b) x^(theta-1) (1 - x^theta)^(b-1): which listed theta gives the largest
log-likelihood; gradient at a given theta; MLE of theta.
9-13 Exponential f(x|lambda) = lambda exp(-lambda x): log-likelihood at a given lambda; MLE n/sum(x);
standard error lambda_hat/sqrt(n); z-statistic for H0: lambda = lambda_0; two-sided p-value.

Each key opens with a "Syntax to memorize" block listing the functions in this order.

## Answer keys
| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | e | c | e | a | c | e | a | c | e | a | d | e | e |
| A | b | a | c | c | d | c | c | a | a | b | c | b | c |
| B | a | d | b | d | a | b | d | c | c | a | d | b | a |
| C | c | e | d | a | a | b | b | a | a | c | a | c | b |

Original values: mean return 0.1172; alpha 0.1742; unconditional variance 4.214; highest conditional
volatility on November 07, 2024; next-day sd 1.866; largest grid log-likelihood at theta = 1.99;
gradient at 1.3 = 4.1216; theta_hat = 1.7443; exponential log-likelihood at 1.21 = -6.4823 (e, none of
the above); lambda_hat = 1.0836; SE = 0.4096; z = -0.7726 (e, none of the above); p = 0.4398 (e, none
of the above).

Notes:
- The ARCH(1) estimates use the lecture's parameterization (Lecture 18.21: omega = exp(par[2]),
  alpha = plogis(par[3])) with tight optim tolerances. Default Nelder-Mead stops slightly early
  (alpha 0.1740 instead of 0.1742), but the answer choice is the same.
- Q5 uses e_T = r_T - mu_hat, as in the lecture forecast sigma^2_(T+1) = omega + alpha e_T^2.

## How the variants differ
- **A:** AAPL daily returns, Jan 03, 2023 to Dec 14, 2026. Density with b = 2.5 and seven observations; gradient at 1.6. Exponential with 8 observations, log-likelihood at 0.9, H0: lambda = 1.5.
- **B:** JPM daily returns, Jun 01, 2022 to Dec 14, 2026. Density with b = 5.0 and five observations; gradient at 1.1. Exponential with 5 observations, log-likelihood at 1.6, H0: lambda = 1.1.
- **C:** AMZN daily returns, Jun 16, 2024 to Dec 14, 2026. Density with b = 3.1 and eight observations; gradient at 2.2. Exponential with 9 observations, log-likelihood at 0.7, H0: lambda = 0.6.
