# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis: Practice A (multiple choice)
# 19 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_A.r
# Self-made variant of the 19-question Final Data Analysis SAMPLE: same question formats and order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package:
# and keep only the observations with age >= 30:
#
# library(wooldridge)
# dat = wooldridge::k401ksubs
# dat = subset(dat, age >= 30)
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
# a. 0.1523   b. 0.1701   c. 0.1988   d. 0.1264   e. 0.1850



# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01762   b. 0.02511   c. 0.01395   d. 0.02148   e. None of the above




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1 (the coefficient on
# inc), without any degrees-of-freedom adjustment?
# a. 0.07112   b. 0.09305   c. 0.08040   d. 0.06420   e. None of the above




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
# log(scrapi) = β0 + β1 d88i + β2 d89i + β3 granti + β4 grant_1i + ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.2010   b. 0.1766   c. 0.2295   d. 0.1548   e. 0.2402



# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1219   b. 0.1583   c. 0.1672   d. 0.1105   e. None of the above




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private nonresidential fixed investment
# in the United States.
#
# library(fredr)
# fredr("PNFIC1",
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
# a. 0.3952   b. 0.5527   c. 0.4203   d. 0.4816   e. 0.5981



# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 0.8146 quarters   b. 1.1023 quarters   c. 0.9487 quarters   d. 1.2350 quarters   e. None of the above




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 0.75, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt) = 0,
#
#                           E(yt) = α + ρE(yt−1)
#
# What is the unconditional mean of the annualized quarterly growth rate of real private nonresidential fixed investment?
# a. 3.214   b. 3.860   c. 4.402   d. 2.975   e. None of the above




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 14.
# Suppose x is a continuous random variable with probability density function
#
#             f (x|θ) = (3.2 × θ) x^(3.2−1) (1 − x^3.2)^(θ−1)
#
# You observe six independent observations of x:
#
#                       0.41    0.62    0.30    0.55    0.72    0.48
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 5.91   b. 3.40   c. 7.80   d. 4.60   e. 2.10




# 13. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.2?
# a. -3.9849   b. 2.6150   c. 3.9849   d. 5.1207   e. None of the Above




# 14. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 4.8730   b. 5.9109   c. 6.4022   d. 3.7518   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 19.
# Many workers quit their job after a short period of time. You have data from 8 workers which
# represents the number of years they were employed in their first job that is provided below
#            X = ( 0.30  1.10  0.25  0.62  1.45  0.08  0.91  0.40 )
#
# You assume that the years that individual i will be employed in their first job (xi) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                    f (xi|λ) = λe^(−λxi)
#
# Given this model,
# What is the value of the log likelihood derived from these 8 observations if λ = 0.9?
# a. -6.2033   b. -4.7150   c. -5.4419   d. -3.9826   e. None of the Above




# 16. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.2874   b. 1.9033   c. 1.5656   d. 2.1140   e. None of the Above




# 17. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.5535   b. 0.4102   c. 0.6920   d. 0.4877   e. None of the Above




# 18. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 0.1184   b. -0.2451   c. 0.3016   d. -0.0917   e. None of the Above




# 19. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.8124   b. 0.9057   c. 0.7641   d. 0.9530   e. None of the Above

