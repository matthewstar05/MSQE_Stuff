# ECON 5021 replication rehearsal script

Practice with a stopwatch. Aim to advance at **1:15** and **3:05** and finish at **5:00**. The Canvas prompt asks for delivery without notes, so use the script during rehearsal and then practice from the slides alone.

## Slide 1 · Research question (0:00 to 1:15)

Does ChatGPT improve cover letters? Recruiters use letters to infer motivation and fit. If AI makes polished writing easier, it could change what a letter tells recruiters about the applicant.

I replicated part of *Labor Market Signals: The Role of Large Language Models*, by Kian Abbas Nejad, Giuseppe Musillo, Till Wicker, and Niccolò Zaccaria, in the *Journal of Labor Economics*.

My replication uses the first experiment. It included 137 student job seekers from Tilburg and Utrecht. Each wrote a letter for an entry-level job at one of four firms. Researchers randomly assigned 65 students to ChatGPT access and prompt training and 72 to a control group. Two recruiters, unaware of each assignment, scored each application, giving 274 ratings.

The experiment used the free version of ChatGPT 3.5 in spring 2024. It’s a legacy model now. In my own use, I saw it lose the thread even in short exchanges. This experiment measures the effect of that 2024 setup, and newer models could perform differently.

## Slide 2 · Regression model (1:15 to 3:05)

Each observation is one recruiter’s score for one applicant. I ran six OLS regressions, one for the overall letter and one for each section. I standardized every score using the control group’s mean and standard deviation. This puts the outcomes on a common scale for comparison.

The subscripts identify the applicant, recruiter, and school. D is one for ChatGPT assignment and zero for control. About 95 percent of the treatment group used ChatGPT, but I estimate the effect of assignment. Beta one measures that intent-to-treat effect in control-group standard deviations. The researchers stratified assignment by university, gender, degree, GPA, and age. Random assignment supports the comparison. Comparing voluntary users with nonusers could bring back selection bias.

X includes baseline CV score, GPA, master’s status, age, and gender. Firm-by-recruiter fixed effects absorb grading differences across recruiter-firm pairs. School fixed effects absorb school differences.

I cluster standard errors by applicant because two recruiters scored each applicant’s letter, and their errors may be correlated.

The rubric gives recruiters five dimensions to score. Layout covers formatting, organization, and clarity. Introduction covers the opening and how it connects the applicant to the role. Experience looks for specific examples of relevant education, work, and skills. Motivation captures interest in the job and fit with the organization. Closing scores how clearly the letter makes its final case for fit.

## Slide 3 · Replication results (3:05 to 5:00)

For the overall score, the estimated effect is plus zero point two two two standard deviations, with a clustered standard error of zero point one one seven. The p-value is about zero point zero six one. That clears the ten percent threshold, and the ninety-five percent confidence interval includes zero. The point estimate is about a fifth of a standard deviation, so the average improvement is modest and there is meaningful uncertainty about its size.

The clearest gains are in the introduction and closing, at about a quarter of a standard deviation each. Both are significant at five percent in their individual regressions. The intervals for layout, experience, and motivation all include zero. A stronger opening and closing can make a letter read better. A recruiter looking for evidence of job-relevant skills may still rely on the experience section.

At the precision reported in the paper, my R results matched every coefficient, standard error, and observation count in the six columns. All 88 cells in the Appendix A1 balance table also matched. There was one discrepancy in the main table’s control-mean row. The closing score has a control mean of zero by construction. The paper puts the control mean for interview likelihood in that spot.

The takeaway is a modest gain in ratings for these student applicants, with the clearest evidence in the introduction and closing. Whether employers would invite more applicants to interview is a separate question.
