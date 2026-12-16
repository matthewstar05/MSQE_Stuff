# ECON 5021 Final Prep: Unit 3 and Unit 4 exam

Prepared Dec 13, 2026 for Matthew Suban; updated Dec 14, 2026 with the Unit 4 Data Analysis Sample; updated Dec 15, 2026 with the 19-question Final Data Analysis sample; updated Dec 15, 2026 with the instructor's updated 20-question Unit 4 Data Analysis Sample.

## Final exam logistics

| Item | What the sources say | Source |
| --- | --- | --- |
| Date, option 1 | "The university scheduled final exam for ECON 5021 is Friday 12/18 at 7:00 AM." | Announcement "Final Exam", Dec 6, 2026 |
| Date, option 2 | "I am going to hold an alternative final exam time on Monday 12/14 at 10:00 AM." | Announcement "Final Exam", Dec 6, 2026 |
| Which sitting | Not recorded in any source read here. The Dec 6 announcement asked students who prefer Friday to tell the instructor. | none |
| Location | Not stated in the announcements. The class meets in 03-207 (syllabus). | Syllabus |
| Syllabus date | "12/16: Final Exam, 7:00 a.m.-9:30 a.m." The later announcements replace this. | `Course_Info/syllabus5021.pdf` |
| Scope | "It seems to me the best path forward is to relabel the final exam as the Unit 3 and Unit 4 exam." The syllabus had said "The final exam will be comprehensive". | Announcement "Final Exam / Course Grading", Dec 10; syllabus |
| Weight | "40% Final exam. (or Unit 3 + Unit 4 exam)" | Announcement Dec 10 |
| Format | "Part A: Computer based 15 multiple choice questions (similar to 1-12 on the practice) (30 minutes)"; "Part B: 2-3 Time-series short-answer (25 minutes)"; "Part C: Computer based 20-25 multiple choice maximum likelihood (75 minutes)". "Part A and B comprise the Unit #3 exam and Part C goes to Unit #4". | Announcement Dec 10 |
| Coding | "You will have to code everything up from scratch during the exam, so please don't plan on preparing code." | Announcement Sep 17 |
| Allowed materials | The syllabus exam policy: students may not "use outside resources, or use generative AI or code-generation tools." No announcement says a cheat sheet is allowed, so no cheat sheet was drafted. | Syllabus |
| Practice material | "Unit 3 Data Analysis Sample v1.pdf" (15 computer-based MCQ; file updated Dec 13, 3:14 PM PT) is now in the Canvas Unit 3 module and saved as `Exercises/Unit 3 Data Analysis Sample v1.pdf`. No official key is posted. | Canvas Unit 3 module; announcement Dec 6 |
| Part B short answers | The Dec 10 announcement promised all Part B short answers. Canvas now has short-answer pages with solutions for Lecture 14 (Time Series) and Lecture 15 (Persistence) in the Unit 3 module, saved in `Exercises/Short_Answers/`. Several posted solutions say only "See lecture notes." No Lecture 13, 16 or 17 pages are posted. The Unit 4 module has "Unit 4 Data Analysis Sample v1.pdf" (added Dec 14). The instructor later updated it: the version supplied by Matthew on Dec 15 (compiled Dec 15, 12:26 PM PT) has 20 MCQ and replaces the Dec 14 version (13 MCQ). | Canvas Unit 3 and Unit 4 modules; announcement Dec 10 |

## What's covered

- **Unit 3 (Parts A and B): time series.** Lecture 13 extensions of the LRM (robust and clustered SE, fixed effects), 14 analysis of time series, 15 persistence (half-life, long-run mean, spurious regression), 16 inference and dynamic models (HAC, FDL), 17 VAR.
- **Unit 4 (Part C): maximum likelihood.** Lecture 18 MLE, 19 numerical optimization and the Rasch model, 20 inference with MLE (LR test, AIC/BIC, normal mixtures including the three-component mixture for VT returns, LSAT).

The instructor did not state lecture ranges for each unit. Lecture 13 is grouped with Unit 3 here by topic, and the Unit 3 Data Analysis Sample supports this: its first 7 questions are on heteroskedasticity, robust SE, fixed effects and clustered SE. See the [study guide](Study_Guide.md) for details.

## Folder index

| Path | Contents |
| --- | --- |
| [README.md](README.md) | This file |
| [Study_Guide.md](Study_Guide.md) | Topic-by-topic guide for Lectures 13-20 |
| [Study_Guide.pdf](Study_Guide.pdf) | PDF version of the study guide |
| [Practice/Practice_Problems.md](Practice/Practice_Problems.md) | Self-made practice: computer-style MCQ, time-series short answer, MLE |
| [Practice/Practice_Solutions.md](Practice/Practice_Solutions.md) | Solutions, with numbers checked in R |
| [Practice/Unit 3 Data Analysis Sample v1.pdf](Practice/Unit%203%20Data%20Analysis%20Sample%20v1.pdf) | Instructor's Unit 3 data analysis sample (15 MCQ) |
| [Practice/Unit3_Sample_Worked_Solutions.md](Practice/Unit3_Sample_Worked_Solutions.md) | My worked solutions to the Unit 3 sample (not official) |
| [Practice/Unit4_Sample_Worked_Solutions.md](Practice/Unit4_Sample_Worked_Solutions.md) | My worked solutions to the updated 20-question Unit 4 sample (not official) |
| [Practice/PartB_Short_Answers_Worked.md](Practice/PartB_Short_Answers_Worked.md) | My worked answers to the Lecture 14 and 15 short answers where the posted solution is blank |
| [Announcements/announcements.md](Announcements/announcements.md) | All 16 Canvas announcements, oldest first, with a summary for the final |
| `Lectures/lectureECON5021.pdf` | Link to the course lecture notes (all lectures) |
| `Data/VT.rds`, `Data/LSAT.rds` | Links to the MLE applied-day data sets |
| `Earlier_Unit_Prep/` | Links to Unit 1 and Unit 2 exam prep and the lecture short-answer folder (now including the Lecture 14 and 15 pages), for exam-format reference |
| `Practice/Lecture_14_*`, `Practice/Lecture_15_*` | Links to the Part B short-answer questions and posted solutions |
| [Data_Analysis/](Data_Analysis/) | Consolidated Part A + Part C (35-question) data-analysis hub: combined practice exams/keys (Original + A–C), runnable R scripts, and the 4-page [Data Analysis Study Guide](Data_Analysis/ECON5021_Final_DA_StudyGuide.pdf) |
| [Exam3_Unit3/](Exam3_Unit3/) | Unit 3 (Part A) data analysis: practice R files (original sample and self-made variants A-C, MCQ and free response), solution keys, and exam-style PDFs |
| [Exam4_Unit4/](Exam4_Unit4/) | Unit 4 (Part C) data analysis: practice R files, built from the instructor's updated 20-question Unit 4 Data Analysis Sample, with self-made variants A-C, solution keys, and exam-style PDFs |
| [Practice/Unit 4 Data Analysis Sample v1.pdf](Practice/Unit%204%20Data%20Analysis%20Sample%20v1.pdf) | Instructor's Unit 4 data analysis sample (updated version, 20 MCQ, compiled Dec 15; replaces the Dec 14 version with 13 MCQ) |
| [Proofs/](Proofs/) | Part B short answers: the only six questions that can appear (Canvas Lecture 14 Q1-Q3 and Lecture 15 Q1-Q3). `ECON5021_Final_Proofs_Questions.pdf` (blank) and `ECON5021_Final_Proofs_Key.pdf` (minimum answer in red, optional reasoning in blue, following the Canvas solutions) |
| [Exam_Final_19Q/](Exam_Final_19Q/) | Self-made practice for the 19-question "ECON 5021 Final Data Analysis SAMPLE 26121000001" (from Downloads, not on Canvas), moved into `Final_Prep/`, with variants A-C, solution keys and exam-style PDFs. See the note below. |

`Lectures/`, `Data/`, `Earlier_Unit_Prep/`, and the instructor samples in `Practice/` are relative
symbolic links, so those files are not duplicated. `Data_Analysis/` consolidates `Exam3_Unit3/` (Part A)
and `Exam4_Unit4/` (Part C) into full 35-question practice runs alongside `Exam_Final_19Q/`. Earlier-unit material is included only because the Unit 1
and 2 exams show the computer MCQ and short-answer style. Per the Dec 10 announcement, the final
covers Units 3 and 4.

## Note on the Downloads "Final Data Analysis SAMPLE 26121000001" (added Dec 15, 2026)

`~/Downloads/ECON 5021 Final Data Analysis SAMPLE 26121000001.pdf` is a 5-page iPhone scan that reached this Mac on
Dec 14, 2026 at 10:43 AM PT through sharing (AirDrop or similar), not from Canvas. Its exam ID dates it to Dec 10,
which is older than the Canvas Unit 3 sample (26121300001) and Unit 4 sample (26121400001). It is not listed on Canvas.
It still looks like an instructor sample: the header, wording, layout and exam-ID scheme match the instructor's other
data analysis papers, and every computed answer matches a printed choice. It has 19 questions: Unit 3 Q1-11, then the
density block, then the exponential block. It leaves out the Unit 3 housing-starts block and the Unit 4 ARCH block, so
it is not the full final format. Its density is parameterized differently from the Unit 4 sample (theta is the second
parameter). Practice files built from it are in [Exam_Final_19Q/](Exam_Final_19Q/); the full reasoning is in its README.

## Updated Unit 4 Data Analysis Sample (Dec 15, 2026)

The Unit 4 Data Analysis Sample was updated by the instructor. The new file (same exam ID 26121400001, compiled Dec 15, 2026, 12:26 PM PT, 8 pages, supplied by Matthew) has 20 multiple choice questions: 1-5 ARCH(1) on AAPL; 6-9 a new density f(x|theta) = sqrt(2)/(theta sqrt(pi)) exp(-x^2/(2 theta^2)); 10-14 exponential MLE (5 observations); 15-20 a new two-component normal mixture on XLE with an LR test. It replaces the Dec 14 version (13 questions: ARCH on GS, density (theta x 4.3), exponential), which remains in git history. `Final_Prep/Exam4_Unit4/` was rebuilt from the new sample: original plus self-made variants A-C, with the same 20 question types and function order. `Final_Prep/Exam3_Unit3/` (Unit 3, 15 questions) is unchanged and its keys still run. Both unit sets are now also consolidated into full 35-question Part A + Part C exams with an R study guide in [Data_Analysis/](Data_Analysis/), and worked solutions to the updated Unit 4 sample are in [Practice/Unit4_Sample_Worked_Solutions.md](Practice/Unit4_Sample_Worked_Solutions.md).

Announced format (Dec 10 announcement): Part A, 15 computer-based MCQ (30 min); Part B, 2-3 time-series short answers (25 min); Part C, 20-25 computer-based MCQ on maximum likelihood (75 min). Parts A and B are the Unit 3 exam and Part C is Unit 4.
