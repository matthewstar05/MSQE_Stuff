# Project 2: A better industry classification than GICS

**Team:** Sydney, Matthew, Daniel (Finance option, assigned Nov 11, 2026)

## Repo Contents

- [`Project2_Proposal.md`](./Project2_Proposal.md) — Grant-style Project 2 proposal (Canvas submission draft), grounded in Chan, Lakonishok, & Swaminathan (2007), MSCI GICS Methodology (2024), Hoberg & Phillips (2016), and Vamvourellis et al. (2023), plus our original empirical pilot horse race across 140 S&P 500 firms.
- [`pilot/pilot_horse_race.py`](./pilot/pilot_horse_race.py) — Reproducible empirical pilot comparing GICS (2/4/6/8-digit) and EDGAR SIC against 10-K Item 1 text-based networks and out-of-fold percentage-weighted classifications across 1Y/3Y/5Y daily and monthly returns.
- [`pilot/gics_hierarchy.csv`](./pilot/gics_hierarchy.csv) — Complete 2024 MSCI 4-tier GICS code table (11 Sectors, 25 Industry Groups, 74 Industries, 163 Sub-Industries).
- Pilot output tables: [`pilot/horse_race_metrics.csv`](./pilot/horse_race_metrics.csv), [`pilot/return_attribution_r2.csv`](./pilot/return_attribution_r2.csv), [`pilot/sector_breakdown.csv`](./pilot/sector_breakdown.csv), [`pilot/sample_soft_weights.csv`](./pilot/sample_soft_weights.csv), [`pilot/results_summary.json`](./pilot/results_summary.json).

## The ask (from the syllabus, Project 2 Options #7)

Standard industry codes group firms in ways that often do not reflect who actually competes with whom. Build an alternative classification — from firm filings, product text, or financial characteristics — and show that it beats GICS at something measurable.

Continues work done for a client last year. SEC filings are public, and there are published text-based classification datasets to benchmark against.

Course-wide rules for Project 2: teams of two or three, everyone codes, and everything lives in a GitHub repo that you use actively throughout (not a place to drop files at the end).

## Dates

| What | When |
| --- | --- |
| Project 2 check-in meeting with Prof. Doremus | **Wed Dec 2, 2026, 3:36–3:48 PM** (in class slot) |
| Project 2 Proposal | **Sun Dec 6, 11:59 PM** per the Nov 19 announcement ("proposal will now be due end of week 14"). Canvas still lists Mon Dec 14, 11:59 PM; plan for Dec 6. |
| Claude Code Certificate | Canvas: Mon Dec 14, 11:59 PM |
| Seminar Series Reflections 1–3 | Canvas: Sat Dec 19, 11:59 PM |

## What to submit for the proposal

From the Nov 19 announcement:

- **Submission is the proposal + the team repo.** Start using the repo now so the professor can see it and help troubleshoot. Keep it organized from the start.
- The professor will send a Google Doc one-pager for each project (not yet posted as of Nov 29) and guidance on the memo structure.
- The final memo should be short and punchy and tailored to your stakeholder: about 5 pages with only a few tables and figures.
- Write a team charter (ways of working, where docs live, the repo, meeting cadence/format/time). Examples: [`../Project_Management/Charter_Examples`](../Project_Management/Charter_Examples).

The Canvas assignment "Project 2 Proposal" has no description yet (online text entry).

## Claude Code Certificate (5%)

Complete one of these and upload a screenshot of the certificate:

1. Free: <https://www.deeplearning.ai/courses/claude-code-a-highly-agentic-coding-assistant>
2. With a paid Claude plan: <https://academy.claude.com/courses/claude-code-101>

Or skip it, and the 5% is filled with your proposal grade.

## Seminar Series Reflections (3 required)

Attend the Economics and Finance Seminar Series at least 3 times this term and submit one reflection per seminar (Reflection 1, 2, 3 on Canvas). Each is about 150–250 words and covers:

1. **Who spoke and on what?** Name the speaker and topic in a sentence or two.
2. **One thing you learned or found interesting.** A specific idea, method, result, or question.
3. **A connection or a question.** How it connects to this course, your project, or economics you know, or a question the talk left you with.

Graded on completion and thoughtfulness. Series schedule: <https://orfalea.calpoly.edu/undergraduate-programs/concentrations/finance/economics-and-finance-seminar-series> (usually Fridays 11:00 AM–12:30 PM, room 03-303). Example talk on Oct 16: Jed DeVaro (CSU East Bay), "Do Women and Men Respond Differently to Pay Ranges in Job Ads?"

## Sources

- Syllabus (Google Doc, "Project 2 Options" and "Semester 1 - Project 2 meetings" tabs): <https://docs.google.com/document/d/1XSDoYp9-C-ynzIrhbvuc7KkR4UT9aNDplVjlD37hNFE/edit>
- Canvas announcements: "Project assignments & No class (Veteran's Day)" (Nov 11), "Claude Code for class - UPDATED" (Nov 17), "Follow up from today's class" (Nov 19), "Seminar time change tomorrow" (Oct 15)
