# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis: Practice B (multiple choice)
# 19 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_B.r
# Self-made variant of the 19-question Final Data Analysis SAMPLE: same question formats and order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package:
# and keep only the observations with age <= 50:
#
# library(wooldridge)
# dat = wooldridge::k401ksubs
# dat = subset(dat, age <= 50)
#
#
#
#
#
#
# Estimate the following OLS regression for the net financial wealth:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 malei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, male is an indicator for being male, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1783   b. 0.1290   c. 0.1562   d. 0.2011   e. 0.1405



# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01806   b. 0.02410   c. 0.01277   d. 0.03052   e. None of the above




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1 (the coefficient on
# inc), without any degrees-of-freedom adjustment?
# a. 0.08104   b. 0.06737   c. 0.05319   d. 0.07442   e. None of the above




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The jtrain dataset contains observations on manufacturing firms from 1987 to 1989. Load
# the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::jtrain
#
#
#
#
#
#
# Consider the following regression for the logarithm of the firm’s scrap rate:
#
# log(scrapi) = β0 + β1 d88i + β2 d89i + β3 granti + β4 grant_1i + β5 log(salesi) + ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.1876   b. 0.2455   c. 0.1603   d. 0.2127   e. 0.2310



# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1650   b. 0.1207   c. 0.1538   d. 0.1781   e. None of the above




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private residential fixed investment
# in the United States.
#
# library(fredr)
# fredr("PRFIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2025-12-31"),
#        units = "pca")
#
#
#
#
#
#
# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.4410   b. 0.2975   c. 0.5128   d. 0.2506   e. 0.3632



# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 0.6845 quarters   b. 0.5210 quarters   c. 0.9077 quarters   d. 0.4432 quarters   e. None of the above




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 0.50, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt) = 0,
#
#                           E(yt) = α + ρE(yt−1)
#
# What is the unconditional mean of the annualized quarterly growth rate of real private residential fixed investment?
# a. 0.714   b. 1.052   c. 0.488   d. 1.337   e. None of the above




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 14.
# Suppose x is a continuous random variable with probability density function
#
#             f (x|θ) = (1.6 × θ) x^(1.6−1) (1 − x^1.6)^(θ−1)
#
# You observe five independent observations of x:
#
#                       0.22    0.51    0.37    0.44    0.60
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 1.90   b. 4.50   c. 2.40   d. 3.06   e. 0.80




# 13. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 2.0?
# a. -0.8672   b. 1.5340   c. 0.8672   d. 2.2015   e. None of the Above




# 14. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.4416   b. 3.7803   c. 3.0621   d. 1.8952   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 19.
# Many workers quit their job after a short period of time. You have data from 5 workers which
# represents the number of years they were employed in their first job that is provided below
#            X = ( 1.20  0.35  0.66  0.15  0.52 )
#
# You assume that the years that individual i will be employed in their first job (xi) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                    f (xi|λ) = λe^(−λxi)
#
# Given this model,
# What is the value of the log likelihood derived from these 5 observations if λ = 1.6?
# a. -2.2580   b. -3.0147   c. -1.6632   d. -2.7815   e. None of the Above




# 16. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.3889   b. 1.7361   c. 2.0833   d. 2.4479   e. None of the Above




# 17. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.6211   b. 0.9502   c. 0.7764   d. 0.5435   e. None of the Above




# 18. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.1. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 0.6554   b. 0.8193   c. 1.0427   d. 0.4916   e. None of the Above




# 19. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.1. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.4126   b. 0.5204   c. 0.3358   d. 0.6890   e. None of the Above

