# ECON 5021 Final Data Analysis practice (19-question combined sample)

Built in the same layout as `../Final_Prep/Exam3_Unit3/` and `../Final_Prep/Exam4_Unit4/`: `practice_final_mcq_*`, `practice_final_frq_*` and
`practice_solutions_*` for the original and the self-made variants A, B, C. Source:
`~/Downloads/ECON 5021 Final Data Analysis SAMPLE 26121000001.pdf` (19 questions; an iPhone scan, not in the repo).

## Is the Downloads sample genuine? (checked Dec 15, 2026)

**Verdict: treat it as a genuine instructor sample, with one caveat: it is not on Canvas.**

| | Downloads "Final Data Analysis SAMPLE 26121000001" | Canvas Unit 3 sample (file 24026648) | Canvas Unit 4 sample (file 24038975) |
| --- | --- | --- | --- |
| Header on the pages | "ECON 5021 Final Data Analysis SAMPLE: 26121000001" | "ECON 5021 Unit 3 Data Analysis SAMPLE: 26121300001" | "ECON 5021 Unit 4 Data Analysis SAMPLE: 26121400001" |
| File type | 5-page iPhone scan (Producer "iOS Version 27.3 (Build 24C65) Quartz PDFContext"), 42 MB | pdfTeX-1.40.27 (Creator TeX), 7 pages incl. answer sheet | pdfTeX-1.40.27 (Creator TeX), 6 pages incl. answer sheet |
| PDF internal creation date | Mon Dec 14, 2026, 10:43:36 AM PT (time of the scan) | Sun Dec 13, 2026, 3:03:28 PM PT | Mon Dec 14, 2026, 11:54:00 AM PT |
| Arrived on this Mac | Dec 14, 2026, 10:43:36 AM PT; quarantine agent `sharingd` (AirDrop or similar sharing), no download URL | synced from Canvas; a Downloads copy at Dec 14, 10:48:53 AM PT came from canvas.calpoly.edu via Arc | synced from Canvas Dec 14, 10:34 PM PT; Canvas file created Dec 14, 12:29 PM PT |
| Exam ID date | Dec 10, 2026 | Dec 13, 2026 | Dec 14, 2026 |

Why it looks genuine:
- The header, the bold-italic "This is the start of a multipart question..." lines, the fonts and the layout match the
  instructor's Unit 1 and Unit 2 data analysis papers in Downloads, which are also iPhone scans received through
  `sharingd`. Those papers carry exam IDs in the same YYMMDD scheme (26092000003, 26101200001).
- Q1-11 use the Unit 3 sample's wording, data and models word for word (k401ksubs OLS/Breusch-Pagan/HC0; jtrain firm
  fixed effects with clustered SE; FPIC1 AR(1), half-life, long-run mean), with different answer choices. Two small
  changes: Q4 asks for the HC0 SE of beta_1 (inc) instead of beta_2 (age), and Q10 tests h = 0.47 instead of 1.37.
- Q15-19 are the Unit 4 exponential block word for word, with different data.
- Every computed answer lands exactly on a printed choice (or on "None of the above"): Q1 0.1718, Q2 0.02087,
  Q4 0.07396, Q5 0.2131, Q8 0.4175, Q9 0.7936, Q11 2.973, Q14 2.3542, Q15 -3.3043, Q16 2.1505, Q17 0.8780,
  Q18 0.3993, Q19 0.6897. Made-up distractors would not line up like that.
- The exam ID date (Dec 10) is the day of the "Final Exam / Course Grading" announcement that set the final's format.

Caveats:
- Canvas does not list it. The Dec 14 Canvas re-check found only the Unit 3 and Unit 4 samples, and the file was
  shared to this Mac rather than downloaded from Canvas.
- It is **older** than the Canvas samples by exam ID (Dec 10 vs Dec 13 and Dec 14), although the scan itself was made
  on Dec 14 at 10:43 AM PT, about an hour before the Unit 4 sample PDF was compiled (11:54 AM PT).
- It is not the full final format. It has 19 questions: Unit 3 Q1-11, then the density block, then the exponential
  block. It leaves out the Unit 3 housing-starts block (Unit 3 Q12-15) and the Unit 4 ARCH block (Unit 4 Q1-5). The
  announced final has 15 Part A questions and 20-25 Part C questions. So use it as extra practice in the same
  question style, and keep `../Final_Prep/Exam3_Unit3/` and `../Final_Prep/Exam4_Unit4/` as the main sets for the full blocks.
- **The density block is parameterized differently from the Unit 4 sample.** Here
  f(x|theta) = (2.1 x theta) x^(2.1-1) (1 - x^2.1)^(theta-1), so theta is the second parameter. In the Unit 4 sample
  f(x|theta) = (theta x 4.3) x^(theta-1) (1 - x^theta)^(4.3-1), so theta is the first. The gradient is therefore
  n/theta + sum(log(1 - x^2.1)).
- **Update Dec 15, 2026:** the instructor updated the Unit 4 sample (same exam ID, compiled Dec 15, 12:26 PM PT).
  It now has 20 questions, and its density is f(x|theta) = sqrt(2)/(theta sqrt(pi)) exp(-x^2/(2 theta^2)), which is
  different again from this sample's density. It also adds an ARCH block on AAPL and a normal-mixture block on XLE.
  The table above describes the Dec 14 Unit 4 sample (6 pages, 13 questions). The rebuilt Unit 4 practice is in
  `../Final_Prep/Exam4_Unit4/`. This 19-question set is unchanged and still runs; treat it as extra practice.

## Files

| File | Contents |
| --- | --- |
| `practice_final_mcq_original.r` | The sample, transcribed: each question as comments with all answer choices, blank lines to work in, data-loading code in comments |
| `practice_final_frq_original.r` | The same questions without the answer choices |
| `practice_solutions_original.r` | Solution key: runs end to end, prints each answer, letter in the comment |
| `practice_final_mcq_{A,B,C}.r`, `practice_final_frq_{A,B,C}.r` | Self-made variants with the same 19 question formats in the same order, with different data and answers |
| `practice_solutions_{A,B,C}.r` | Keys for the variants |
| `DA_Original.pdf`, `DA_Practice{A,B,C}.pdf` | Printable exam-style PDFs (same style as `../Final_Prep/Exam3_Unit3/`) |
| `DA_Original_Key.pdf`, `DA_Practice{A,B,C}_Key.pdf` | The same PDFs with the correct option highlighted |
| `tex/` | LaTeX sources (`tectonic tex/DA_PracticeA.tex`, run from `tex/`) |
| `gen_exam_final.py` | Script that writes the R files and LaTeX bodies from the question data |

The keys are the assistant's, not the instructor's: no official key exists for this sample.
Questions 8-11 download data from FRED, so the keys need internet access. They use the same FRED key as
`Scripts/fredr_example.R`.

## Question sequence (same in every version)
1-4 k401ksubs OLS of nettfa on inc, age, male (C: fsize), e401k: R-squared; Breusch-Pagan auxiliary R-squared;
BP conclusion; HC0 SE for beta_1 (inc).
5-7 jtrain firm fixed effects, firm-clustered SE: within-R-squared; clustered SE for grant; conclusion for H0: grant = 0.
8-11 AR(1) on a FRED investment growth series: OLS rho; half-life; conclusion for H0: h = h0; long-run mean.
12-14 Density f(x|theta) = (a x theta) x^(a-1) (1 - x^a)^(theta-1): which listed theta gives the largest
log-likelihood; gradient at a given theta; MLE of theta.
15-19 Exponential f(x|lambda) = lambda exp(-lambda x): log-likelihood at a given lambda; MLE n/sum(x);
SE lambda_hat/sqrt(n); z-statistic for H0: lambda = lambda_0; two-sided p-value.

Each key opens with a "Syntax to memorize" block listing the functions in this order.

## Answer keys
| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 | 18 | 19 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | c | b | e | a | c | e | c | b | b | a | d | c | e | d | a | a | b | c | b |
| A | b | d | e | c | a | e | b | d | c | a | b | a | c | b | c | c | a | a | b |
| B | c | a | e | b | d | e | c | e | a | a | a | d | c | c | a | b | c | b | a |
| C | d | c | e | a | b | c | a | c | d | a | a | e | a | b | c | d | a | c | a |

Original values: R2 0.1718; BP auxiliary R2 0.02087; BP rejects at 0.1%; HC0 SE of inc 0.07396; within-R2 0.2131;
clustered SE for grant 0.1433 (e, none of the above); grant p = 0.0437; rho 0.4175; half-life 0.7936; h = 0.47 not
rejected at 10% (delta method, p = 0.169); long-run mean 2.973; largest grid log-likelihood at theta = 1.52; gradient
at 0.7 = 5.0190 (e, none of the above; -5.0190 is listed as d); theta_hat 2.3542; exponential log-likelihood at 0.86
= -3.3043; lambda_hat 2.1505; SE 0.8780; z = 0.3993; p = 0.6897.

Notes:
- Q10 (test of the half-life): the key uses the delta method, as in `../Final_Prep/Exam3_Unit3/`. For the original, testing the
  equivalent restriction on rho directly gives p = 0.082 (b) instead of p = 0.169 (a). For A, B and C both tests give
  (a). No official key is available to settle which one is intended.
- Original Q13: the gradient is +5.0190, and the printed choices include -5.0190 but not +5.0190, so the answer is
  "None of the Above".

## How the variants differ
- **A:** Q1-4 use k401ksubs restricted to age >= 30. Q5-7 drop log(sales) and log(employ) from the jtrain model.
  Q8-11 use real private nonresidential fixed investment (PNFIC1) and test h = 0.75. Density with a = 3.2 and six
  observations; gradient at 1.2. Exponential with 8 observations, log-likelihood at 0.9, H0: lambda = 1.5.
- **B:** Q1-4 use k401ksubs restricted to age <= 50. Q5-7 drop log(employ). Q8-11 use real private residential fixed
  investment (PRFIC1) and test h = 0.50. Density with a = 1.6 and five observations; gradient at 2.0. Exponential
  with 5 observations, log-likelihood at 1.6, H0: lambda = 1.1.
- **C:** Q1-4 use fsize instead of male. Q5-7 drop log(sales). Q8-11 use FPIC1 from 2007 through 2019 and test
  h = 1.30. Density with a = 4.0 and seven observations; gradient at 1.5. Exponential with 9 observations,
  log-likelihood at 0.7, H0: lambda = 0.6.
