# FRED setup so the fredr calls in this file run
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Practice C (self-made) (multiple choice)
# 35 questions total: Part A (Q1-15, Unit 3 Time Series) + Part C (Q16-35, Unit 4 Maximum Likelihood).
# Type each commented code block on the blank lines under it, then write code for each question.
# Note: In Part C (Q16-20), load library(dplyr) BEFORE calling lag(returns) — stats::lag does not shift numeric vectors.
# Key: practice_final_da_solutions_C.r

# ============================================================================
# PART A (Unit 3): Time Series & LRM Extensions  --  Questions 1-15
# ============================================================================

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::k401ksubs









# Estimate the following OLS regression:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 fsizei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, fsize is family size, and e401k indicates eligibility for a
# 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1753   b. 0.1928   c. 0.1578   d. 0.1402   e. 0.1453




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.02750   b. 0.02115   c. 0.01753   d. 0.01481   e. 0.01798




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1, without any degrees-
# of-freedom adjustment?
# a. 0.02630   b. 0.08373   c. 0.09345   d. 0.06579   e. None of the above




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The crime4 dataset contains observations on 90 North Carolina counties from 1981 to 1987.
# Load the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::crime4









# Consider the following regression for the logarithm of the county crime rate:
#
#     lcrmrteit = β0 +β1 lprbarrit +β2 lprbconvit +β3 lprbprisit +β4 lavgsenit +β5 lpolpcit +...+uit
#
# The variables lprbarr, lprbconv and lprbpris are the logarithms of the probabilities of arrest,
# conviction and prison, and lavgsen is the logarithm of the average sentence. The variable
# lpolpc is the logarithm of police per capita. The model also includes year indicators for 1983
# through 1987.
# The variable county identifies each county, which appears in multiple years. Estimate the
# model using county fixed effects, with standard errors clustered at the county level.
# What is the within-R 2 of the estimated model?
# a. 0.4990   b. 0.4339   c. 0.3688   d. 0.3254   e. 0.4839




# 6. What is the county-clustered standard error for the estimated coefficient on lpolpc?
# a. 0.0929   b. 0.1140   c. 0.0845   d. 0.0760   e. 0.1014




# 7. Consider the null hypothesis that the coefficient on lpolpc equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private
# fixed investment in the United States.

# library(fredr)
# fredr("FPIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2019-12-31"),
#        units = "pca")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.6399   b. 0.8111   c. 0.5333   d. 0.7111   e. 0.8533




# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 2.2359 quarters   b. 2.5326 quarters   c. 2.0326 quarters   d. 2.9325 quarters   e. 1.8294 quarters




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 1.37, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt ) = 0,
#
#                           E(yt ) = α + ρE(yt−1 )
#
# What is the unconditional mean of the annualized quarterly growth rate of real private fixed
# investment?
# a. 3.068   b. 2.056   c. 2.812   d. 2.556   e. 2.045




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on housing starts growth and building permits
# growth in the South from FRED, both expressed as a percent change from 1 year ago, and
# merges the series by date. The sample covers January 01, 2000 through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# starts_data = fredr("HOUSTS",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(starts = value)
#
# permits_data = fredr("PERMITS",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(permits = value)
#
# dat = inner_join(starts_data, permits_data, by = "date")





# Using these data, estimate the time-series regression model
#
#                                  startst = α + βpermitst + εt
# where startst represents South housing starts growth and permitst represents South
# building permits growth.
# According to the OLS estimates, a 10-percentage-point increase in South building permits
# growth is associated with what change in South housing starts growth?
# a. 11.340 percentage points   b. 0.872 percentage points   c. 10.468 percentage points   d. 8.723 percentage points   e. 7.851 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −1.907   b. −4.178   c. −3.262   d. −3.814   e. None of the above




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 2   b. 1   c. 3   d. 5   e. 4




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −2.610   b. −4.078   c. −3.178   d. −3.962   e. None of the above


# ============================================================================
# PART C (Unit 4): Maximum Likelihood Estimation  --  Questions 16-35
# ============================================================================

# 16. This is the start of a multipart question. The information below pertains to question 16 to question 20.
# The following R code retrieves daily stock returns for NVIDIA (NVDA) from Yahoo Finance, expressed as percentage points. The sample covers January 02, 2024 through December 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("NVDA",
#   from = as.Date("2024-01-02"),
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
# a. 0.18737 percent   b. 0.18544 percent   c. 0.25013 percent   d. 0.24358 percent   e. 0.14053 percent




# 17. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.3520   b. 0.2253   c. 0.2816   d. 0.4083   e. 0.1690




# 18. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 7.595   b. 10.836   c. 3.251   d. 12.158   e. 10.572




# 19. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. April 10, 2025   b. November 24, 2026   c. January 28, 2025   d. February 23, 2024   e. November 23, 2026




# 20. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 4.095   b. 3.251   c. 2.331   d. 2.842   e. 2.756




# 21. This is the start of a multipart question. The information below pertains to question 21 to question 24.
# Suppose x is a continuous random variable with probability density function
#
#                                           √
#                                                        x2
#                                   √2
#                          f (x | θ) =    √ exp −
#                                  θ π            2 × θ2
#
# You observe 5 independent observations of x:
#
#                           5.503   0.918   2.337   4.121   1.774
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 2.15   b. 2.74   c. 3.12   d. 3.55   e. 4.08




# 22. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 2.6?
# a. −8.08   b. −12.63   c. −12.30   d. −8.20   e. −10.10




# 23. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 2.6?
# a. −1.3039   b. 0.6519   c. 1.3039   d. 1.8254   e. 1.4539




# 24. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.931   b. 2.382   c. 1.856   d. 3.368   e. 4.042




# 25. This is the start of a multipart question. The information below pertains to question 25 to question 29.
# Many workers quit their job after a short period of time. You have data from 7 workers which represents the number of years they were employed in their first job that is provided below
#
#                           X = 0.01 0.34 0.67 0.15 0.95 1.42 0.58
#
# You assume that the years that individual i will be employed in their first job (xi ) can be represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 7 observations if λ = 1.3?
# a. −3.5195   b. −2.4636   c. −4.7513   d. −4.6195   e. None of the Above




# 26. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 0.5886   b. 2.2087   c. 1.2743   d. 1.6990   e. None of the Above




# 27. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.2427   b. 0.4124   c. 0.8990   d. 0.4495   e. None of the Above




# 28. Given the information above.
# Consider the null hypothesis that H0 : λ = 2. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −0.4687   b. 0.4687   c. −1.2400   d. −0.7030   e. None of the Above




# 29. Given the information above.
# Consider the null hypothesis that H0 : λ = 2. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.3197   b. 0.3607   c. 0.6393   d. 0.8311   e. None of the Above




# 30. This is the start of a multipart question. The information below pertains to question 30 to question 35.
# The following R code retrieves daily returns for SPDR S&P 500 ETF Trust (SPY) from Yahoo Finance, expressed as percentage points. The sample covers January 03, 2022 through December 15, 2026.
#
# library(quantmod)
# prices = getSymbols("SPY",
#   from = as.Date("2022-01-03"),
#   to = as.Date("2026-12-15"),
#   auto.assign = FALSE)
#
# returns = 100*as.vector(dailyReturn(Ad(prices)))
# n = length(returns)
# returns = returns[2:n]
#








# Suppose we model daily SPY returns, rt , using a mixture of two normal distributions. We know that the first component has mean µ1 = −0.400 and standard deviation σ1 = 1.80, but its mixing probability π1 is unknown. Specifically,
#
#                     rt ∼ π1 N(−0.400, 1.80²) + π2 N(µ2 , σ2 2 ),
#
# where π1 + π2 = 1.
# What is the sample average daily return for SPY?
# a. 0.05841 percent   b. 0.02295 percent   c. 0.07672 percent   d. 0.01372 percent   e. 0.04172 percent




# 31. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.400, 1.80²).
#
# What is the value of the log-likelihood under this assumption?
# a. −1887   b. −1795   c. −2142   d. −1928   e. −2313




# 32. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.400, 1.80²). What is the estimated mixing probability π̂1 for this component?
# a. 0.7898   b. 0.2102   c. 0.2838   d. 0.1472   e. 0.2602




# 33. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.400. What is the maximized value of the log-likelihood for this restricted model?
# a. −1795   b. −2142   c. −1887   d. −1928   e. −1736




# 34. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.400. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 133.4   b. 320.2   c. 226.8   d. 306.8   e. 266.8




# 35. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.400 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
