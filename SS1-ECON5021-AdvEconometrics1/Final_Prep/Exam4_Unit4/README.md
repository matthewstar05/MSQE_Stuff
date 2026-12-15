# ECON 5021 Unit 4 Data Analysis practice (Part C of the final)

Built in the same layout as `../Exam3_Unit3/`: `practice_exam4_mcq_*`, `practice_exam4_frq_*` and
`practice_solutions_*` for the original and the variants A, B, C. Source: the instructor's updated
`../../Exercises/Unit 4 Data Analysis Sample v1.pdf` (exam ID 26121400001, **20 questions**, 8 pages,
PDF compiled Tue Dec 15, 2026, 12:26 PM PT; supplied by Matthew on Dec 15). It replaces the Dec 14
version of the same file (6 pages, 13 questions: ARCH on GS, density (theta x 4.3), exponential with
7 observations). The Dec 14 version stays in git history (commit 2945161).

| File | Contents |
| --- | --- |
| `practice_exam4_mcq_original.r` | The updated sample, transcribed: each question as comments with all answer choices, blank lines to work in, data-loading code in comments |
| `practice_exam4_frq_original.r` | The same questions without the answer choices |
| `practice_solutions_original.r` | Solution key: runs end to end, prints each answer, letter in the comment |
| `practice_exam4_mcq_{A,B,C}.r`, `practice_exam4_frq_{A,B,C}.r` | Self-made variants with the same 20 question formats and function order, different data and answers |
| `practice_solutions_{A,B,C}.r` | Keys for the variants |
| `DA_Original.pdf`, `DA_Practice{A,B,C}.pdf` | Printable exam-style PDFs (same style as `../Exam3_Unit3/`) |
| `DA_Original_Key.pdf`, `DA_Practice{A,B,C}_Key.pdf` | The same PDFs with the correct option highlighted |
| `tex/` | LaTeX sources (`pdflatex DA_PracticeA.tex` or `tectonic DA_PracticeA.tex`, run from `tex/`) |

The keys are the assistant's, not the instructor's: no official key was posted for the sample.
Questions 1-5 and 15-20 download prices from Yahoo Finance, so the keys need internet access. Yahoo
can revise adjusted prices, which can move the last digit.

## What changed from the Dec 14 sample
- 13 -> 20 questions; the answer sheet now covers 1-20.
- Q1-5 ARCH(1): same questions, now AAPL (was GS), July 07, 2024 to December 14, 2026.
- Q6-9 density: new density f(x|theta) = sqrt(2)/(theta sqrt(pi)) exp(-x^2/(2 theta^2)), 6 observations,
  and 4 questions (the old Q6-8 used f(x|theta) = (theta x 4.3) x^(theta-1) (1 - x^theta)^(4.3-1) and asked
  for the gradient). Now: largest grid log-likelihood; log-likelihood at theta = 3.6; derivative at
  theta = 3.6; MLE of theta = sqrt(mean(x^2)).
- Q10-14 exponential: same questions as the old Q9-13, with 5 observations (was 7), log-likelihood at
  lambda = 0.89, H0: lambda = 1.5.
- Q15-20 new block: two-component normal mixture on XLE daily returns, Dec 22, 2021 to Dec 15, 2026,
  with component 1 fixed at N(-0.677, 2.85^2): sample average; log-likelihood if all returns are from
  component 1; pi_1 hat; restricted maximum log-likelihood with mu2 = -0.677; LR statistic; most
  stringent significance level.

## Question sequence (same in every version)
1-5 ARCH(1) by MLE on daily stock returns from Yahoo Finance (`quantmod`, data built as in the sample):
average return; MLE of alpha; unconditional variance omega/(1 - alpha); day with the highest conditional
volatility; next-day conditional sd forecast.
6-9 Density f(x|theta) = sqrt(2)/(theta sqrt(pi)) exp(-x^2/(2 theta^2)): which listed theta gives the largest
log-likelihood; log-likelihood at a given theta; derivative of the log-likelihood at that theta; MLE of theta.
10-14 Exponential f(x|lambda) = lambda exp(-lambda x): log-likelihood at a given lambda; MLE n/sum(x);
standard error lambda_hat/sqrt(n); z-statistic for H0: lambda = lambda_0; two-sided p-value.
15-20 Two-component normal mixture r ~ pi1 N(mu1, sigma1^2) + pi2 N(mu2, sigma2^2), with mu1 and sigma1 given:
sample average; log-likelihood with all returns from component 1; pi1 hat from the unrestricted mixture MLE;
restricted maximum log-likelihood with mu2 = mu1; LR = 2(LL_ur - LL_r); most stringent significance level
(chi-square with 1 df).

Each key opens with a "Syntax to memorize" block listing the functions in this order.

## Answer keys
| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 | 20 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | d | e | b | e | c | e | c | b | d | d | d | b | e | e | d | e | c | b | b | e |
| A | c | d | a | e | b | c | b | a | e | c | b | d | e | c | a | d | a | c | e | e |
| B | e | b | d | c | a | c | d | e | a | e | a | c | b | e | d | b | e | c | d | e |
| C | a | c | e | b | d | d | e | c | d | a | d | e | a | c | e | c | b | d | e | e |

Original values, compared with the printed choices:
| Q | Computed | Printed choice |
| --- | --- | --- |
| 1 | mean return 0.08130 | d 0.08130 |
| 2 | alpha hat 0.2748 | e 0.2748 |
| 3 | omega/(1 - alpha) = 2.9894 | b 2.990 (see note) |
| 4 | highest conditional volatility April 10, 2025 | e |
| 5 | next-day sd 1.549 | c 1.549 |
| 6 | grid log-likelihoods -19.99, -15.66, -14.58, -13.58, -12.59; largest at theta = 3.36 | e 3.36 |
| 7 | log-likelihood at 3.6 = -12.50 | c -12.50 |
| 8 | derivative at 3.6 = 0.2532 | b 0.2532 |
| 9 | theta hat = 3.864 | d 3.864 |
| 10 | exponential log-likelihood at 0.89 = -2.6920 | d -2.6920 |
| 11 | lambda hat = 2.1097 | d 2.1097 |
| 12 | SE = 0.9435 | b 0.9435 |
| 13 | z = 0.6462 (not listed) | e None of the Above |
| 14 | p = 0.5181 (not listed) | e None of the Above |
| 15 | XLE mean return 0.08647 | d 0.08647 |
| 16 | component-1 log-likelihood -2697.64 | e -2698 |
| 17 | pi1 hat = 0.1204 (mu2 hat 0.186, sigma2 hat 1.315; unrestricted LL -2316.58) | c 0.1204 |
| 18 | restricted LL (mu2 = -0.677) = -2476.17 | e -2476 |
| 19 | LR = 2(-2316.58 + 2476.17) = 319.2 | b 319.2 |
| 20 | LR p-value about 2e-71 | e reject at the 0.1% level |

Notes:
- Q3: the tightly converged ARCH estimate gives 2.9894, which rounds to 2.989, but the printed choice is
  2.990. Default Nelder-Mead gives 2.9880, and Nelder-Mead on the untransformed parameters gives 2.9901.
  2.990 is the only choice near the computed value (the next nearest is 3.249), so the key is (b).
- The ARCH(1) estimates use the lecture's parameterization (Lecture 18.21: omega = exp(par[2]),
  alpha = plogis(par[3])), with tight optim tolerances and a BFGS polish.
- Q5 uses e_T = r_T - mu_hat, as in the lecture forecast sigma^2_(T+1) = omega + alpha e_T^2.
- Mixture: pi1 is parameterized by a logit and sigma2 by a log, and optim (BFGS) is run from many starting
  values (210 unrestricted, 49 restricted), keeping the best non-degenerate fit; nlm gives the same answer.
  Some restricted starts end at degenerate solutions (pi1 -> 1, which gives the component-1 log-likelihood),
  which is why the multi-start search matters. In every version the LR test rejects at the 0.1% level, so
  Q20 is (e) in the original and in A, B and C.

## How the variants differ
- **A:** ARCH on MSFT daily returns, Jan 03, 2023 to Dec 14, 2026. Density with 6 observations, log-likelihood and derivative at 2.9. Exponential with 6 observations, log-likelihood at 0.75, H0: lambda = 1.2. Mixture on XLF, Dec 22, 2021 to Dec 15, 2026, component 1 N(-0.5, 2.0^2).
- **B:** ARCH on JPM daily returns, Jun 01, 2022 to Dec 14, 2026. Density with 7 observations, log-likelihood and derivative at 4.4. Exponential with 4 observations, log-likelihood at 1.10, H0: lambda = 0.9. Mixture on XLK, Jan 02, 2020 to Dec 15, 2026, component 1 N(-0.8, 3.0^2).
- **C:** ARCH on NVDA daily returns, Jan 02, 2024 to Dec 14, 2026. Density with 5 observations, log-likelihood and derivative at 2.6. Exponential with 7 observations, log-likelihood at 1.30, H0: lambda = 2.0. Mixture on SPY, Jan 03, 2022 to Dec 15, 2026, component 1 N(-0.4, 1.8^2).
