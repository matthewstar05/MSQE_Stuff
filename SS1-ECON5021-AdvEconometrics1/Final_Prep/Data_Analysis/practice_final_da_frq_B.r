# FRED setup so the fredr calls in this file run
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Practice B (self-made) (free response)
# 35 questions total: Part A (Q1-15, Unit 3 Time Series) + Part C (Q16-35, Unit 4 Maximum Likelihood).
# Type each commented code block on the blank lines under it, then write code for each question.
# Note: In Part C (Q16-20), load library(dplyr) BEFORE calling lag(returns) — stats::lag does not shift numeric vectors.
# Key: practice_final_da_solutions_B.r

# ============================================================================
# PART A (Unit 3): Time Series & LRM Extensions  --  Questions 1-15
# ============================================================================

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The wage1 dataset contains observations on wages of workers in the United States. Load the
# data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::wage1









# Estimate the following OLS regression:
#
#     wagei = β0 + β1 educi + β2 experi + β3 tenurei + β4 femalei + ui
#
# The dependent variable wage measures average hourly earnings. The variable educ measures
# years of education, exper is years of potential experience, tenure is years with the current
# employer, and female is an indicator for being female.
# What is the R 2 from the OLS regression above?




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1, without any degrees-
# of-freedom adjustment?




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The wagepan dataset contains observations on 545 young men followed from 1980 to 1987.
# Load the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::wagepan









# Consider the following regression for the logarithm of the hourly wage:
#
#     lwageit = β0 +β1 unionit +β2 marriedit +β3 d81t +...+β9 d87t +uit
#
# The variable union indicates whether the worker’s wage is set by a union contract, and
# married indicates whether the worker is married. The variables d81 to d87 are year
# indicators.
# The variable nr identifies each worker, who appears in multiple years. Estimate the model
# using worker fixed effects, with standard errors clustered at the worker level.
# What is the within-R 2 of the estimated model?




# 6. What is the worker-clustered standard error for the estimated coefficient on union?




# 7. Consider the null hypothesis that the coefficient on union equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the monthly civilian unemployment rate in the United States.

# library(fredr)
# fredr("UNRATE",
#        observation_start = as.Date("2000-01-01"),
#        observation_end = as.Date("2026-10-01"),
#        units = "lin")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?




# 9. Given the information above.
# The half-life of a shock is the number of months h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 20.00, where h is the half-life measured in months.
# What is the strongest conclusion we can draw from this hypothesis test?




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt ) = 0,
#
#                           E(yt ) = α + ρE(yt−1 )
#
# What is the unconditional mean of the monthly civilian unemployment rate?




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on new one-family houses sold (growth) and
# building permits for one-unit structures (growth) from FRED, both expressed as a percent
# change from 1 year ago, and merges the series by date. The sample covers January 01, 2000
# through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# sold_data = fredr("HSN1F",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(sold = value)
#
# permits_data = fredr("PERMIT1",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(permits = value)
#
# dat = inner_join(sold_data, permits_data, by = "date")





# Using these data, estimate the time-series regression model
#
#                                  soldt = α + βpermitst + εt
# where soldt represents the growth in new one-family houses sold and permitst represents
# the growth in building permits for one-unit structures.
# According to the OLS estimates, a 10-percentage-point increase in one-unit building permits
# growth is associated with what change in the growth of new one-family houses sold?




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?


# ============================================================================
# PART C (Unit 4): Maximum Likelihood Estimation  --  Questions 16-35
# ============================================================================

# 16. This is the start of a multipart question. The information below pertains to question 16 to question 20.
# The following R code retrieves daily stock returns for JPMorgan Chase (JPM) from Yahoo Finance, expressed as percentage points. The sample covers June 01, 2022 through December 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("JPM",
#   from = as.Date("2022-06-01"),
#   to = as.Date("2026-12-14"),
#   auto.assign = FALSE)
#
# returns = 100*as.vector(dailyReturn(Ad(prices)))
# n = length(returns)
# dat = data.frame(
#   date = as.Date(index(prices))[3:n],
#   r = returns[3:n],
#   lr = lag(returns)[3:n]
# )
#








# Consider the following ARCH(1) model for daily stock returns:
#
#                                 rt = µ + εt ,
#                                 εt ∼ N(0, σt2 ),
#                                σt2 = ω + αε2t−1 ,
#
# where µ is the expected daily return, σt2 is the conditional variance, ω > 0, and 0 < α < 1. Estimate the parameters of this ARCH(1) model by maximum likelihood using the data you constructed.
# What is the average return in the sample you constructed?




# 17. Given the information above.
# What is the maximum likelihood estimate of α?




# 18. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?




# 19. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?




# 20. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?




# 21. This is the start of a multipart question. The information below pertains to question 21 to question 24.
# Suppose x is a continuous random variable with probability density function
#
#                                           √
#                                                        x2
#                                   √2
#                          f (x | θ) =    √ exp −
#                                  θ π            2 × θ2
#
# You observe 7 independent observations of x:
#
#                           1.256   2.803   6.114   0.452   3.947   4.690   2.215
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?




# 22. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 4.4?




# 23. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 4.4?




# 24. Given the information above.
# What is the maximum likelihood estimate of θ?




# 25. This is the start of a multipart question. The information below pertains to question 25 to question 29.
# Many workers quit their job after a short period of time. You have data from 4 workers which represents the number of years they were employed in their first job that is provided below
#
#                           X = 0.20 0.05 0.88 1.37
#
# You assume that the years that individual i will be employed in their first job (xi ) can be represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 4 observations if λ = 1.1?




# 26. Given the information above.
# What is the maximum likelihood estimate of λ?




# 27. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?




# 28. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?




# 29. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?




# 30. This is the start of a multipart question. The information below pertains to question 30 to question 35.
# The following R code retrieves daily returns for Technology Select Sector SPDR Fund (XLK) from Yahoo Finance, expressed as percentage points. The sample covers January 02, 2020 through December 15, 2026.
#
# library(quantmod)
# prices = getSymbols("XLK",
#   from = as.Date("2020-01-02"),
#   to = as.Date("2026-12-15"),
#   auto.assign = FALSE)
#
# returns = 100*as.vector(dailyReturn(Ad(prices)))
# n = length(returns)
# returns = returns[2:n]
#








# Suppose we model daily XLK returns, rt , using a mixture of two normal distributions. We know that the first component has mean µ1 = −0.800 and standard deviation σ1 = 3, but its mixing probability π1 is unknown. Specifically,
#
#                     rt ∼ π1 N(−0.800, 3²) + π2 N(µ2 , σ2 2 ),
#
# where π1 + π2 = 1.
# What is the sample average daily return for XLK?




# 31. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.800, 3²).
#
# What is the value of the log-likelihood under this assumption?




# 32. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.800, 3²). What is the estimated mixing probability π̂1 for this component?




# 33. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.800. What is the maximized value of the log-likelihood for this restricted model?




# 34. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.800. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?




# 35. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.800 using a likelihood ratio test?
