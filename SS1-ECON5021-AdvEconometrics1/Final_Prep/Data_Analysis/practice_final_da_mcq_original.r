# FRED setup so the fredr calls in this file run
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Original Sample (Unit 3 + Unit 4) (multiple choice)
# 35 questions total: Part A (Q1-15, Unit 3 Time Series) + Part C (Q16-35, Unit 4 Maximum Likelihood).
# Type each commented code block on the blank lines under it, then write code for each question.
# Note: In Part C (Q16-20), load library(dplyr) BEFORE calling lag(returns) — stats::lag does not shift numeric vectors.
# Key: practice_final_da_solutions_original.r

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
#     nettfai = β0 + β1 inci + β2 agei + β3 malei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, male is an indicator for being male, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.2302   b. 0.2149   c. 0.1271   d. 0.1718   e. 0.1855




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.02256   b. 0.02358   c. 0.02704   d. 0.02087   e. None of the above




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂2, without any degrees-
# of-freedom adjustment?
# a. 0.05963   b. 0.04605   c. 0.09690   d. 0.04050   e. None of the above




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The jtrain dataset contains observations on manufacturing firms from 1987 to 1989. Load
# the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::jtrain









# Consider the following regression for the logarithm of the firm’s scrap rate:
#
#     log(scrapi) = β0 +β1 d88i +β2 d89i +β3 granti +β4 grant_1i +β5 log(salesi )+β6 log(employi )+ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.1810   b. 0.2007   c. 0.2131   d. 0.1652   e. 0.1157




# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.0871   b. 0.1094   c. 0.1433   d. 0.1310   e. None of the above




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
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
#        observation_end = as.Date("2025-12-31"),
#        units = "pca")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.2159   b. 0.2956   c. 0.4175   d. 0.5133   e. 0.3698




# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 1.1801 quarters   b. 0.9105 quarters   c. 0.9418 quarters   d. 1.0018 quarters   e. None of the above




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
# a. 2.973   b. 2.101   c. 1.692   d. 2.633   e. None of the above




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on housing starts growth and building permits
# growth from FRED, both expressed as a percent change from 1 year ago, and merges the
# series by date. The sample covers May 01, 2012 through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# starts_data = fredr("HOUST",
#   observation_start = as.Date("2012-05-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(starts = value)
#
# permits_data = fredr("PERMIT",
#   observation_start = as.Date("2012-05-01"),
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
# where startst represents housing starts growth and permitst represents building permits
# growth.
# According to the OLS estimates, a 10-percentage-point increase in building permits growth
# is associated with what change in housing starts growth?
# a. 5.857 percentage points   b. 11.656 percentage points   c. 6.769 percentage points   d. 9.706 percentage points   e. 8.394 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −3.504   b. −1.944   c. −1.643   d. −3.044   e. None of the above




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 2   b. 4   c. 1   d. 5   e. 3




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −3.254   b. −1.538   c. −1.660   d. −2.387   e. None of the above


# ============================================================================
# PART C (Unit 4): Maximum Likelihood Estimation  --  Questions 16-35
# ============================================================================

# 16. This is the start of a multipart question. The information below pertains to question 16 to question 20.
# The following R code retrieves daily stock returns for Apple (AAPL) from Yahoo Finance, expressed as percentage points. The sample covers July 07, 2024 through December 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("AAPL",
#   from = as.Date("2024-07-07"),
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
# a. 0.10677 percent   b. 0.08704 percent   c. 0.09977 percent   d. 0.08130 percent   e. 0.12012 percent




# 17. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.3091   b. 0.3445   c. 0.1655   d. 0.3973   e. 0.2748




# 18. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 3.249   b. 2.990   c. 1.714   d. 2.168   e. 1.909




# 19. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. January 16, 2025   b. October 21, 2025   c. November 04, 2026   d. June 16, 2026   e. April 10, 2025




# 20. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.445   b. 1.257   c. 1.549   d. 0.843   e. 0.997




# 21. This is the start of a multipart question. The information below pertains to question 21 to question 24.
# Suppose x is a continuous random variable with probability density function
#
#                                           √
#                                                        x2
#                                   √2
#                          f (x | θ) =    √ exp −
#                                  θ π            2 × θ2
#
# You observe 6 independent observations of x:
#
#                           3.772   0.790   0.861   3.351   3.930   6.878
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 1.703   b. 2.147   c. 2.353   d. 2.649   e. 3.36




# 22. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 3.6?
# a. −9.95   b. −7.94   c. −12.50   d. −6.58   e. −18.59




# 23. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 3.6?
# a. 0.3433   b. 0.2532   c. 0.1318   d. 0.2733   e. 0.1958




# 24. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 3.535   b. 5.471   c. 4.434   d. 3.864   e. 5.019




# 25. This is the start of a multipart question. The information below pertains to question 25 to question 29.
# Many workers quit their job after a short period of time. You have data from 5 workers which represents the number of years they were employed in their first job that is provided below
#
#                           X = 0.08 0.00 0.02 0.73 1.54
#
# You assume that the years that individual i will be employed in their first job (xi ) can be represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 5 observations if λ = 0.89?
# a. −1.3923   b. −1.7187   c. −2.3893   d. −2.6920   e. None of the Above




# 26. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.6584   b. 2.6510   c. 2.8510   d. 2.1097   e. None of the Above




# 27. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.4851   b. 0.9435   c. 0.5892   d. 0.8534   e. None of the Above




# 28. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. 0.7501   b. 0.7163   c. 0.8637   d. 0.5608   e. None of the Above




# 29. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.2964   b. 0.3371   c. 0.7213   d. 0.3669   e. None of the Above




# 30. This is the start of a multipart question. The information below pertains to question 30 to question 35.
# The following R code retrieves daily returns for Energy Select Sector SPDR Fund (XLE) from Yahoo Finance, expressed as percentage points. The sample covers December 22, 2021 through December 15, 2026.
#
# library(quantmod)
# prices = getSymbols("XLE",
#   from = as.Date("2021-12-22"),
#   to = as.Date("2026-12-15"),
#   auto.assign = FALSE)
#
# returns = 100*as.vector(dailyReturn(Ad(prices)))
# n = length(returns)
# returns = returns[2:n]
#








# Suppose we model daily XLE returns, rt , using a mixture of two normal distributions. We know that the first component has mean µ1 = −0.677 and standard deviation σ1 = 2.85, but its mixing probability π1 is unknown. Specifically,
#
#                     rt ∼ π1 N(−0.677, 2.85²) + π2 N(µ2 , σ2 2 ),
#
# where π1 + π2 = 1.
# What is the sample average daily return for XLE?
# a. 0.12226 percent   b. 0.09311 percent   c. 0.04627 percent   d. 0.08647 percent   e. 0.10202 percent




# 31. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.677, 2.85²).
#
# What is the value of the log-likelihood under this assumption?
# a. −2954   b. −2863   c. −3203   d. −3097   e. −2698




# 32. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.677, 2.85²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1659   b. 0.0785   c. 0.1204   d. 0.0896   e. 0.0636




# 33. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.677. What is the maximized value of the log-likelihood for this restricted model?
# a. −3474   b. −2919   c. −2268   d. −2696   e. −2476




# 34. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.677. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 181.0   b. 319.2   c. 361.8   d. 454.3   e. 213.8




# 35. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.677 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
