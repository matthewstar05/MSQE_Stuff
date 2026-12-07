# ECON 5021 replication rehearsal script

Practice with a stopwatch. Aim to advance at **1:30** and **3:10** and finish at **5:00**. The Canvas prompt asks for delivery without notes, so use the script during rehearsal and then practice from the slides alone.

## Slide 1 · Research question (0:00 to 1:30)

Hi everyone. Today I’m going to walk through my replication of *Labor Market Signals: The Role of Large Language Models* by Abbas Nejad et al. It’s a *Journal of Labor Economics* paper about whether ChatGPT helps people write better cover letters.

I picked this paper because I’m job hunting. I’ve been using language models and automating parts of the process to reach more employers. I’m at about three thousand applications, which got me wondering whether earlier research shows any benefit to using AI on résumés or cover letters.

The study used the free version of ChatGPT 3.5 in spring 2024. It’s a legacy model now, and in my own use I saw it lose the thread even in short exchanges. A newer model could give different results.

My replication uses the first experiment. It included 137 student job seekers from Tilburg and Utrecht. Each wrote a letter for an entry-level job at one of four firms. Researchers randomly assigned 65 students to ChatGPT access and prompt training and 72 to a control group. Two recruiters scored each application without knowing the applicant’s assignment. Those 274 ratings are what go into the regression on the next slide.

## Slide 2 · Regression model (1:30 to 3:10)

Each row in the data is one recruiter’s score for one applicant. I ran six OLS regressions, one for the overall letter and one for each scoring dimension. I standardized the scores using the control group’s mean and standard deviation so the estimates are on the same scale.

On the slide, D is one if the applicant was offered ChatGPT and prompt training. About 95 percent of that group actually used it. Beta one gives the effect of the offer in control-group standard deviations. The offer was randomized. People who choose to use AI on their own might already differ from people who choose to skip it.

The controls are baseline CV score, GPA, master’s status, age, and gender. The fixed effects account for differences across schools and across recruiters at each firm. I cluster the standard errors by applicant because two ratings of the same letter can have related errors.

Here’s what the five dimensions mean. Layout is formatting, organization, and clarity. Introduction is how the opening connects the applicant to the role. Experience is the evidence they give about relevant work or skills. Motivation is why they want the job and how they fit. Closing is how well they bring their case together.

## Slide 3 · Replication results (3:10 to 5:00)

The overall score went up by an estimated zero point two two standard deviations. The clustered standard error was about zero point one two, and the p-value was zero point zero six one. So it clears the ten percent threshold. The ninety-five percent confidence interval still includes zero. I’d call that a modest positive estimate with some uncertainty about the size of the gain.

The clearest gains were in the introduction and closing, at about a quarter of a standard deviation each. Both are significant at five percent in their individual regressions. The intervals for layout, experience, and motivation include zero. So the tool seems to help with how the letter opens and closes. The evidence is weaker for the parts that tell a recruiter about the applicant’s qualifications or interest in the job.

I got the same coefficients, standard errors, and sample sizes in R as the paper reports in those six columns. All 88 entries in the balance table matched too. One thing I noticed was that the table prints the control mean for interview likelihood under the closing score. The closing score’s control mean is zero because of how it’s standardized.

For my own job search, I take this as evidence that AI can help polish a letter. The recruiters’ interview ratings didn’t show a clear gain. I’d still want to see what happens to actual callbacks.
