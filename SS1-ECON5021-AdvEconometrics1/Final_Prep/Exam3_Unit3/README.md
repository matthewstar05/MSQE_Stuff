# ECON 5021 Unit 3 Data Analysis practice (Part A of the final)

Built to match the Exam 2 layout in `../../Exam2/`: `practice_exam2_mcq_*`, `practice_exam2_frq_*` and
`practice_solutions_*` for the original and the variants A, B, C. Source: the instructor's
`../../Exercises/Unit 3 Data Analysis Sample v1.pdf` (exam ID 26121300001, 15 questions).

| File | Contents |
| --- | --- |
| `practice_exam3_mcq_original.r` | The sample, transcribed: each question as comments with all answer choices, blank lines to work in, data-loading code in comments |
| `practice_exam3_frq_original.r` | The same questions without the answer choices |
| `practice_solutions_original.r` | Solution key: runs end to end, prints each answer, letter in the comment |
| `practice_exam3_mcq_{A,B,C}.r`, `practice_exam3_frq_{A,B,C}.r` | Self-made variants with the same 15 question formats and different data and answers |
| `practice_solutions_{A,B,C}.r` | Keys for the variants |
| `DA_Original.pdf`, `DA_Practice{A,B,C}.pdf` | Printable exam-style PDFs (same style as `../../Exam2/DataAnalysis`) |
| `DA_Original_Key.pdf`, `DA_Practice{A,B,C}_Key.pdf` | The same PDFs with the correct option highlighted |
| `tex/` | LaTeX sources (`tectonic tex/DA_practiceA.tex`, run from `tex/`) |

The keys are the assistant's, not the instructor's: no official key was posted for the sample.
Questions 8-15 download data from FRED, so the keys need internet access. They use the same FRED
key as `../../Scripts/fredr_example.R`.

## Answer keys
| | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Original | d | d | e | e | c | c | c | c | e | c | a | e | e | c | e |
| A | d | c | e | c | d | a | b | a | e | b | d | a | b | e | d |
| B | c | e | e | b | d | e | e | d | a | b | d | c | e | e | a |
| C | a | b | e | e | b | c | e | d | c | a | d | d | e | a | e |

Q10 (test of the half-life): the key uses the delta method for h = ln(0.5)/ln(rho). Testing the
equivalent restriction on rho directly gives a different conclusion for the original (b instead of
c), and for A and B as well. No official key is available to settle which one is intended.

## How the variants differ
- **A:** Q1-4 use k401ksubs restricted to age >= 35. Q5-7 drop log(sales) and log(employ) from the
  jtrain fixed-effects model. Q8-11 use real private nonresidential fixed investment (PNFIC1) and
  test h = 1.45. Q12-15 use Midwest housing starts and permits, 2005-01 to 2026-10.
- **B:** Q1-4 use wage1 (wage on educ, exper, tenure, female; HC0 for educ). Q5-7 use wagepan with
  worker fixed effects and worker-clustered SE. Q8-11 use the monthly unemployment rate (UNRATE,
  level), 2000-01 to 2026-10, with the half-life in months and a test of h = 20. Q12-15 use new
  one-family houses sold on one-unit permits, 2000-01 to 2026-10.
- **C:** Q1-4 use k401ksubs with fsize instead of male, and HC0 for inc. Q5-7 use crime4 with county
  fixed effects and county-clustered SE. Q8-11 use FPIC1 from 2007 through 2019. Q12-15 use South
  housing starts and permits, 2000-01 to 2026-10.
