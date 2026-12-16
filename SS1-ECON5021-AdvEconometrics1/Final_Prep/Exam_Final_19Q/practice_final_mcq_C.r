# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis: Practice C (multiple choice)
# 19 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_C.r
# Self-made variant of the 19-question Final Data Analysis SAMPLE: same question formats and order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::k401ksubs
#
#
#
#
#
#
# Estimate the following OLS regression for the net financial wealth:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 fsizei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, fsize is the family size, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1602   b. 0.1938   c. 0.1247   d. 0.1753   e. 0.2090



# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01688   b. 0.02703   c. 0.02115   d. 0.01294   e. None of the above




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1 (the coefficient on
# inc), without any degrees-of-freedom adjustment?
# a. 0.07476   b. 0.06103   c. 0.08912   d. 0.05288   e. None of the above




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
# log(scrapi) = β0 + β1 d88i + β2 d89i + β3 granti + β4 grant_1i + β5 log(employi) + ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.1903   b. 0.2179   c. 0.2461   d. 0.1725   e. 0.2338



# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1324   b. 0.1790   c. 0.1558   d. 0.1116   e. None of the above




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private fixed investment
# in the United States.
#
# library(fredr)
# fredr("FPIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2019-12-31"),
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
# a. 0.5834   b. 0.7746   c. 0.7111   d. 0.6402   e. 0.8195



# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 1.7402 quarters   b. 2.3155 quarters   c. 1.5520 quarters   d. 2.0326 quarters   e. None of the above




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 1.30, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt) = 0,
#
#                           E(yt) = α + ρE(yt−1)
#
# What is the unconditional mean of the annualized quarterly growth rate of real private fixed investment?
# a. 2.556   b. 3.107   c. 1.988   d. 2.840   e. None of the above




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 14.
# Suppose x is a continuous random variable with probability density function
#
#             f (x|θ) = (4.0 × θ) x^(4.0−1) (1 − x^4.0)^(θ−1)
#
# You observe seven independent observations of x:
#
#                       0.70    0.58    0.81    0.66    0.75    0.62    0.79
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 2.20   b. 4.60   c. 1.40   d. 5.50   e. 3.18




# 13. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.5?
# a. 2.4649   b. -2.4649   c. 3.7106   d. 1.3382   e. None of the Above




# 14. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.6508   b. 3.1793   c. 4.0217   d. 2.1874   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 19.
# Many workers quit their job after a short period of time. You have data from 9 workers which
# represents the number of years they were employed in their first job that is provided below
#            X = ( 0.12  0.95  0.40  1.60  0.22  0.71  0.33  1.05  0.58 )
#
# You assume that the years that individual i will be employed in their first job (xi) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                    f (xi|λ) = λe^(−λxi)
#
# Given this model,
# What is the value of the log likelihood derived from these 9 observations if λ = 0.7?
# a. -6.1055   b. -8.4470   c. -7.3821   d. -5.2318   e. None of the Above




# 16. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.2081   b. 1.8121   c. 1.3591   d. 1.5101   e. None of the Above




# 17. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.5034   b. 0.6712   c. 0.4027   d. 0.5879   e. None of the Above




# 18. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.6. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 1.4464   b. 2.1696   c. 1.8080   d. 1.2053   e. None of the Above




# 19. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.6. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.0706   b. 0.1058   c. 0.0423   d. 0.1411   e. None of the Above

