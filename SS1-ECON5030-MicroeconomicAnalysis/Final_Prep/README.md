# ECON 5030 Final Prep

Prepared Dec 13, 2026 for Matthew Suban.

## Final exam logistics

| Item | What the sources say | Source |
| --- | --- | --- |
| Weight | "40% Final Exam (Comprehensive)" | Syllabus, `Course_Info/Syllabus Economics 511_26-1.pdf` |
| Class meeting | "Fall 9:10pm-10:20am Tuesday- Thursday", "Room: 03-207" (the "pm" is presumably a typo) | Syllabus |
| Date and time | **Not confirmed on Canvas.** The registrar's Fall 2026 final exam schedule puts a TR class starting at 9:00 or 9:30 am on **Tuesday, December 15, 2026, 10:00 am-12:30 pm**. This is inferred from the schedule, not confirmed by the instructor. | registrar.calpoly.edu/fall-final-exam-schedule |
| Location | Not stated on Canvas. The registrar says exams are held in the regularly assigned classroom, so probably 03-207. Not confirmed. | Registrar; syllabus |
| Format, allowed materials, cheat sheet | Not stated in any source, including Canvas. No cheat sheet was drafted because none is known to be allowed. | none |
| Announcements | Canvas was read directly on Dec 13: ECON 5030 has no announcements. The syllabus body on Canvas is empty, there is no review or final module, and the modules hold only the syllabus, notes, PS1-4 and the midterm. Nothing on Canvas gives the final date or room. | See [Announcements/announcements.md](Announcements/announcements.md) |

**Canvas does not confirm the date, time or room. Check with the instructor before the exam.**

## What's covered

The syllabus calls the final comprehensive. Your handwritten notes from the Dec 10 review session ("class overview & exam topics") mark these as exam topics:
- Bayesian game: "put in normal form and analyze it; write form, game matrix, dots, NE" (PS4).
- "market games, cournot, collusion, revelation principle (mechanism design)".
- "competition, production (inefficiency), first welfare theorem"; "implication of efficiency (equity) w/ perfect competition".
- "first degree price discrimination"; "quantity only matters when separating consumers".
- "pre-midterm: Study the midterm": preferences and utility representation, choice under risk, normal form and solution concepts, SPNE, repeated games.

These are your own notes, not an official topic list.

## Folder index

| Path | Contents |
| --- | --- |
| [README.md](README.md) | This file |
| [Study_Guide.md](Study_Guide.md) | Original 2026 midterm and PS1–PS4 prompts, walkthroughs, and concise exam answers |
| [Study_Guide.pdf](Study_Guide.pdf) | Printable guide with linked chapter navigation |
| [Practice/Predicted_Final_Questions.pdf](Practice/Predicted_Final_Questions.pdf) | Unofficial five-question practice final based on the topics flagged in review |
| [Practice/Predicted_Final_Walkthrough.pdf](Practice/Predicted_Final_Walkthrough.pdf) | Exact practice prompts, walkthroughs, and what to write for each subpart |
| [Practice/Combined_Exam_Key.pdf](Practice/Combined_Exam_Key.pdf) | Predicted final and 2026 midterm in exam layout, with concise blue answers |
| [Practice/Practice_Problems.md](Practice/Practice_Problems.md) | Self-made practice problems in PS and midterm style |
| [Practice/Practice_Solutions.md](Practice/Practice_Solutions.md) | Solutions to the self-made practice |
| [Announcements/announcements.md](Announcements/announcements.md) | Sources checked for final exam details |
| `Review_Session/econ5030_final_review_session_2026-12-10.pdf` | Copy of your handwritten review-session notes |
| `Course_Notes/` | Links to the course notes (Chapters 1-8) and the IO Chapter 5 notes |
| `Problem_Sets/` | Links to ProblemSet1-4 (problems, solution keys, your submissions and learning guides) |
| `Midterm/` | Links to the 2026 midterm, answer keys, midterm study guide, topic notes, and sample midterms |

The subfolders contain relative symbolic links, so the files are not duplicated.

To rebuild the PDF, run this from the Final_Prep folder with Pandoc and Tectonic installed.

```sh
pandoc Study_Guide.md -f markdown+gfm_auto_identifiers-smart \
  --shift-heading-level-by=-1 -H Study_Guide_Layout.tex \
  -V fontsize=11pt -V geometry='letterpaper,margin=0.85in' \
  -M colorlinks=true -V linkcolor=teal -V urlcolor=teal \
  --pdf-engine=tectonic -o Study_Guide.pdf
```

To rebuild the practice final and key, run this from the Final_Prep folder.

```sh
cd Practice
for doc in Predicted_Final_Questions Predicted_Final_Walkthrough; do
  pandoc "$doc.md" -f markdown+gfm_auto_identifiers-smart \
    --shift-heading-level-by=-1 -H ../Study_Guide_Layout.tex -H Predicted_Final_Layout.tex \
    -V fontsize=11pt -V geometry='letterpaper,margin=0.85in' \
    -M colorlinks=true -V linkcolor=teal -V urlcolor=teal \
    --pdf-engine=tectonic -o "$doc.pdf"
done
```

The [combined key source](Practice/Combined_Exam_Key.tex) builds with `tectonic Combined_Exam_Key.tex` from Practice.

