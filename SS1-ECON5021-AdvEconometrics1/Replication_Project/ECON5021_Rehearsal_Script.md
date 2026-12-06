# ECON 5021 replication rehearsal script

Practice with a stopwatch. Aim to advance at **1:15** and **3:05** and finish at **5:00**. The Canvas prompt asks for delivery without notes, so use the script during rehearsal and then practice from the slides alone.

## Slide 1 · Research question (0:00 to 1:15)

If two applicants have similar experience and one gets help from ChatGPT, will a recruiter rate that cover letter more highly? That question matters because recruiters use letters to learn about applicants. If AI makes polished writing easier to produce, a polished letter may tell the recruiter less about the person behind it.

I replicated part of *Labor Market Signals: The Role of Large Language Models*, by Kian Abbas Nejad, Giuseppe Musillo, Till Wicker, and Niccolò Zaccaria. The *Journal of Labor Economics* accepted the paper in 2026.

My replication uses the first experiment. It included 137 student job seekers from Tilburg and Utrecht. Each wrote a letter for an entry-level position at one of four firms. The researchers randomly assigned 65 students to ChatGPT access and prompt training and 72 to the control group. Two recruiters scored each application without knowing the applicant’s assignment. That gives us 274 ratings, with two observations per applicant.

## Slide 2 · Regression model (1:15 to 3:05)

The unit of observation is one recruiter’s evaluation of one applicant. I estimated six OLS regressions, one for the overall cover-letter score and one for each of the five sections. For each outcome, I subtracted the control group’s mean and divided by its standard deviation. That puts all six estimates on the same scale.

In the equation, D equals one for an applicant assigned ChatGPT access and prompt training and zero for a control applicant. Beta one is the coefficient I care about. It tells us how much the score changes, in control-group standard deviations, when the researchers assign someone to the ChatGPT group. Since assignment was randomized, this is an intent-to-treat estimate. Comparing people who chose to use ChatGPT with people who chose to skip it could reintroduce selection bias if those groups differ in writing ability or familiarity with AI.

I control for the baseline CV score, GPA, master’s program status, age, and gender. The CV was submitted before treatment, so it captures information that the writing assignment could not have changed. Firm-by-recruiter fixed effects absorb differences in how recruiters at each firm grade, and school fixed effects absorb average differences across schools.

Finally, I cluster standard errors by applicant. Two people scored the same letter, so something about that letter can affect both ratings. Clustering allows those errors to be correlated.

## Slide 3 · Replication results (3:05 to 5:00)

For the overall score, the estimated effect is plus zero point two two two standard deviations, with a clustered standard error of zero point one one seven. The p-value is about zero point zero six one. That clears the ten percent threshold, and the ninety-five percent confidence interval includes zero. The point estimate is about a fifth of a standard deviation, so the average improvement is modest and there is meaningful uncertainty about its size.

The clearest gains are in the introduction and closing, at about a quarter of a standard deviation each. Both are significant at the five percent level in their individual regressions. The experience and motivation effects are smaller, and both confidence intervals include zero. That pattern matters for screening because a stronger opening and closing can make a letter read better, while recruiters may still look to the experience section to learn about an applicant’s qualifications.

At the precision reported in the paper, my R results matched every coefficient, standard error, and observation count in the six columns. All 88 cells in the Appendix A1 balance table also matched. There was one discrepancy in the main table’s control-mean row. The closing score has a control mean of zero by construction. The paper puts the control mean for interview likelihood in that spot.

The takeaway is a modest gain in ratings for these student applicants, with the clearest evidence in the introduction and closing. Whether employers would invite more applicants to interview is a separate question.
