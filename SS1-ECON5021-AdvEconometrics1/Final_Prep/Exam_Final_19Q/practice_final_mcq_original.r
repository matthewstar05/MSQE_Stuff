# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis: Original sample (multiple choice) - exam 26121000001
# 19 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_original.r
# Transcribed from '~/Downloads/ECON 5021 Final Data Analysis SAMPLE 26121000001.pdf' (iPhone scan,
# received Dec 14, 2026 via AirDrop/sharingd; not posted on Canvas). See README.md for the authenticity check.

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
#     nettfai = β0 + β1 inci + β2 agei + β3 malei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, male is an indicator for being male, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.2395   b. 0.1297   c. 0.1718   d. 0.0863   e. 0.2218



# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01357   b. 0.02087   c. 0.02510   d. 0.03096   e. None of the above




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1 (the coefficient on
# inc), without any degrees-of-freedom adjustment?
# a. 0.07396   b. 0.06695   c. 0.05038   d. 0.06295   e. None of the above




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
# log(scrapi) = β0 + β1 d88i + β2 d89i + β3 granti + β4 grant_1i + β5 log(salesi) + β6 log(employi) + ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.2570   b. 0.1476   c. 0.2131   d. 0.1145   e. 0.2364



# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1694   b. 0.1864   c. 0.1546   d. 0.1979   e. None of the above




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
# a. 0.2812   b. 0.4175   c. 0.4603   d. 0.4382   e. 0.5753



# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 1.0724 quarters   b. 0.7936 quarters   c. 0.8381 quarters   d. 1.1875 quarters   e. None of the above




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 0.47, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt) = 0,
#
#                           E(yt) = α + ρE(yt−1)
#
# What is the unconditional mean of the annualized quarterly growth rate of real private fixed investment?
# a. 3.502   b. 3.962   c. 4.169   d. 2.973   e. None of the above




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 14.
# Suppose x is a continuous random variable with probability density function
#
#             f (x|θ) = (2.1 × θ) x^(2.1−1) (1 − x^2.1)^(θ−1)
#
# You observe five independent observations of x:
#
#                       0.55    0.35    0.67    0.68    0.65
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 4.91   b. 0.357   c. 1.52   d. 3.93   e. 0.0624




# 13. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 0.7?
# a. 4.1030   b. -2.9915   c. 3.3687   d. -5.0190   e. None of the Above




# 14. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 1.5192   b. 1.2722   c. 1.1838   d. 2.3542   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 19.
# Many workers quit their job after a short period of time. You have data from 6 workers which
# represents the number of years they were employed in their first job that is provided below
#            X = ( 0.45  0.09  0.80  1.19  0.19  0.07 )
#
# You assume that the years that individual i will be employed in their first job (xi) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                    f (xi|λ) = λe^(−λxi)
#
# Given this model,
# What is the value of the log likelihood derived from these 6 observations if λ = 0.86?
# a. -3.3043   b. -4.0227   c. -4.9462   d. -1.8864   e. None of the Above




# 16. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 2.1505   b. 2.5901   c. 1.4446   d. 2.0560   e. None of the Above




# 17. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 1.2677   b. 0.8780   c. 0.9265   d. 0.6499   e. None of the Above




# 18. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.8. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 0.4956   b. 0.2788   c. 0.3993   d. 0.2478   e. None of the Above




# 19. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.8. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.5276   b. 0.6897   c. 0.9635   d. 0.7520   e. None of the Above

