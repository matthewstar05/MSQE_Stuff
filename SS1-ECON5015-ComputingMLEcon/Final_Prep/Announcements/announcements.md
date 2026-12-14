# ECON 5015: Final exam sources

Updated Dec 13, 2026, after Canvas became reachable again.

## What Canvas shows

Canvas was read directly on Dec 13, 2026 through the Canvas API, using the signed-in session in Arc.

- **Announcements:** none. Both `/api/v1/announcements?context_codes[]=course_192233` and
  `/api/v1/courses/192233/discussion_topics?only_announcements=true` returned 0 announcements, and the
  course navigation has no Announcements tab. There is no Canvas announcement about the final to quote.
- **Syllabus page:** links to `syllabus_2026.pdf` (in `Course_Info/`). Quoted below.
- **Modules:** six modules. The last, "Machine Learning", ends with `practice_final_2024.docx` and
  `practice_final_2024_solutions.docx`, which are already in `Resources/`.
- **Assignments:** seven Canvas assignments, none with a December due date.
- **Pages:** only "Course Details" (catalog description). **Front page:** none (404). **Files listing:** restricted (403), so files were checked through modules and links.
- **Calendar events:** none in December.
- Every file linked from the 5015 modules is already in the repo.

## Syllabus (Course_Info/syllabus_2026.pdf)

> Final: Thursday December 17 (1:00 - 3:30 PM)

> Final Exam Week: 12/17: Final Exam 1:00-3:30 PM

> Grading: 40% Weekly Assignments and other HW and in-class assignments; 5% Quiz; 20% Midterm; 35% Final

> Prior to each exam, I will clearly define the material you will be responsible for.

Class time TR 12:00 PM-1:20 PM, location 03-207. The syllabus does not say where the final is held,
what format it takes, or whether notes or a cheat sheet are allowed. No Canvas source found on Dec 13
defines the final's material, despite the syllabus sentence above.

Tentative outline, weeks 9-15 (the post-midterm material):

- Week 9: Data Collection: API, XML
- Week 10: Data Collection: JSON, web scraping
- Week 11: Introduction to Relational Databases; SQL Queries
- Week 12: SQL Queries
- Week 13: Introduction to Statistical Learning; Model Selection
- Week 14: Cross Validation; Decision Trees
- Week 15: Clustering; Catch-up and Review

## Local notes: Resources/finalinfo.md (untracked file in the repo, author and date not recorded)

These are notes saved in the repo on Dec 10. They are not an official announcement, so confirm them.

> some question regarding json/beautifulsoup
> no scikitlearn memorization, but 3/5 are aspects of model selection (which one would be best?)
> no ridge/lasso
> create variants of the practice final, could have ridge/lasso (understand differences, and why use over linear regression?)
> writing SQL queries as part of the final (2 queries)
> schema will be the same as on the practice exam
> slightly more ML than the previous classes

How to read the ridge/lasso lines: "no ridge/lasso" suggests ridge/lasso code will not be asked.
The next line says to understand the differences and why you would use them over linear
regression. So study the concepts, not the sklearn syntax.

## Practice final 2024 (Resources/practice_final_2024.docx)

The practice final has six questions:

1. Write functions (sum of squares, absolute value, swap in place) and give their O() complexity.
2. Dictionaries: the advantage over parallel arrays, building a lookup dictionary, a lookup expression.
3. Write a Newton-Raphson maximizer.
4. Trace code: scope, and mutation of lists.
5. Machine learning concepts: choosing a method for a binary outcome, why training MSE is not used for model selection, a drawback of k-means.
6. SQL on the Northwind database: a WHERE filter, a join with GROUP BY, and a nested query for the "best" group.

