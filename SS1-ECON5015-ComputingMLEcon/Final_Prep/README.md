# ECON 5015 Final Prep

Computing and Machine Learning for Economics (Aric Shafran), Fall 2026. Built Dec 13, 2026.

## Final exam logistics

| Item | What is known | Source |
| --- | --- | --- |
| Date and time | **Thursday, December 17, 2026, 1:00-3:30 PM** | Syllabus: "Final: Thursday December 17 (1:00 - 3:30 PM)". This matches the registrar's block for TR 12:00 classes. |
| Location | Not stated for the final on Canvas. The class meets in 03-207. | Syllabus |
| Weight | 35% of the grade | Syllabus: "35% Final" |
| Format | Not stated anywhere on Canvas (announcements, syllabus, modules, assignments) or in the syllabus. The 2024 practice final, the last item in the Canvas modules, has code-writing, code-tracing, conceptual ML questions and SQL queries. | Practice final |
| SQL | Local notes: "writing SQL queries as part of the final (2 queries)"; "schema will be the same as on the practice exam" (Northwind) | `Resources/finalinfo.md` (unofficial) |
| ML | Local notes: "no scikitlearn memorization, but 3/5 are aspects of model selection (which one would be best?)"; "slightly more ML than the previous classes" | `Resources/finalinfo.md` |
| Ridge/lasso | Local notes: "no ridge/lasso", then "could have ridge/lasso (understand differences, and why use over linear regression?)" | `Resources/finalinfo.md` |
| JSON | Local notes: "some question regarding json/beautifulsoup" | `Resources/finalinfo.md` |
| Allowed materials / cheat sheet | **Unknown.** Nothing on Canvas says whether notes are allowed. | none |

Canvas was read directly on Dec 13. ECON 5015 has no announcements at all (the announcements
list is empty and the course navigation has no Announcements tab), and its modules end with the
2024 practice final. The syllabus says: "Prior to each exam, I will clearly define the material you
will be responsible for." No Canvas page, module item or assignment found does that for the final,
so the format, room and allowed materials remain unconfirmed. See
[Announcements/announcements.md](Announcements/announcements.md).

## What's covered (signals)

- Practice final 2024: functions and O() complexity, dictionaries, Newton-Raphson, tracing code (scope and mutability), choosing an ML method, why training MSE is not used for model selection, a k-means drawback, and three SQL queries on Northwind.
- Syllabus weeks 9-15: API/XML, JSON and web scraping, relational databases and SQL, statistical learning and model selection, cross validation, decision trees, clustering, review.
- The practice final also covers pre-midterm Python skills.

## Folder index

| Path | Contents |
| --- | --- |
| [Cram_Guide/ECON5015_Final_2Page_Study_Guide.pdf](Cram_Guide/ECON5015_Final_2Page_Study_Guide.pdf) | 2-page guide: page 1 Northwind SQL (tables, query shape, 6 patterns) and dictionaries; page 2 which model to use, reading a results table, and model selection |
| [Study_Guide.md](Study_Guide.md) / [Study_Guide.pdf](Study_Guide.pdf) | Topic-by-topic guide with formulas, worked patterns, pitfalls and review files |
| [Practice/Practice_Problems.md](Practice/Practice_Problems.md) | Self-made practice problems modeled on the practice final and homework |
| [Practice/Practice_Solutions.md](Practice/Practice_Solutions.md) | Solutions to the self-made problems |
| [Announcements/announcements.md](Announcements/announcements.md) | Canvas check (no announcements), syllabus quotes, local final notes, practice final outline |
| [Practice_Exams/practice_final_3x/](Practice_Exams/practice_final_3x/) | Self-made Practice Final 2 (3x the 2024 practice final, every problem type tripled, plus JSON/BeautifulSoup): [questions](Practice_Exams/practice_final_3x/ECON5015_Practice_Final_3x.pdf), a [write-on version](Practice_Exams/practice_final_3x/ECON5015_Practice_Final_3x_WriteOn.pdf) with answer space sized to each question for iPad annotation, and [solution key](Practice_Exams/practice_final_3x/ECON5015_Practice_Final_3x_Solutions.pdf). SQL uses the Northwind diagram from the practice final |
| [Practice_Exams/](Practice_Exams/) | 2024 practice final and solutions, 2025 midterm solutions, midterm practice, midterm cram guide |
| [Lectures/](Lectures/) | ISL intro, model selection, penalized regression, classification trees, random forests, databases, data transformation |
| [Notebooks_and_Scripts/](Notebooks_and_Scripts/) | Decision trees notebook, JSON/XML import, pandas, dictionaries, functions, mutability, ML scripts |
| [Homeworks/](Homeworks/) | HW5-HW10, model selection, ridge, trees and forests (prompts, data, your solutions) |

The subfolders contain **relative symlinks** to the original files elsewhere in the course folder,
so nothing is duplicated. Open them as usual. On GitHub they show as links.

No cheat sheet was drafted, because no source says a cheat sheet is allowed.

