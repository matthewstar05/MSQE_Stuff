# FRED setup so the fredr calls in this file run
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Practice B (self-made) (multiple choice)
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
# a. 0.3999   b. 0.2908   c. 0.3635   d. 0.3272   e. 0.4544




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.03635   b. 0.05875   c. 0.09653   d. 0.07135   e. 0.08394




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1, without any degrees-
# of-freedom adjustment?
# a. 0.06702   b. 0.06093   c. 0.04874   d. 0.06428   e. 0.07311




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
# a. 0.1436   b. 0.1571   c. 0.1942   d. 0.1689   e. 0.1824




# 6. What is the worker-clustered standard error for the estimated coefficient on union?
# a. 0.0254   b. 0.0208   c. 0.0184   d. 0.0277   e. None of the above




# 7. Consider the null hypothesis that the coefficient on union equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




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
# a. 0.7092   b. 1.0401   c. 1.1347   d. 0.9456   e. 0.8456




# 9. Given the information above.
# The half-life of a shock is the number of months h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 12.3871 months   b. 11.1484 months   c. 17.8708 months   d. 15.4839 months   e. 12.8871 months




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 20.00, where h is the half-life measured in months.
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
# What is the unconditional mean of the monthly civilian unemployment rate?
# a. 6.731   b. 6.109   c. 5.109   d. 5.609   e. 6.170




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
# a. 9.851 percentage points   b. 6.062 percentage points   c. 7.578 percentage points   d. 6.820 percentage points   e. 9.093 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −8.346   b. −4.173   c. −7.955   d. −3.381   e. None of the above




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 3   b. 2   c. 4   d. 5   e. 6




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −3.381   b. −4.081   c. −3.462   d. −4.226   e. −2.197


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
# a. 0.09538 percent   b. 0.10976 percent   c. 0.12226 percent   d. 0.07054 percent   e. 0.09405 percent




# 17. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.1496   b. 0.1197   c. 0.0957   d. 0.1735   e. 0.0718




# 18. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 1.961   b. 1.492   c. 2.562   d. 2.227   e. 1.893




# 19. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. April 10, 2025   b. April 07, 2025   c. November 07, 2024   d. April 17, 2023   e. April 04, 2025




# 20. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.402   b. 1.775   c. 1.492   d. 1.612   e. 1.150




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
# a. 2.62   b. 3.19   c. 3.44   d. 3.88   e. 4.51




# 22. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 4.4?
# a. −11.41   b. −17.83   c. −16.46   d. −14.26   e. −12.36




# 23. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 4.4?
# a. −0.2701   b. −0.7563   c. −0.3902   d. −0.6602   e. −0.5402




# 24. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 3.576   b. 3.068   c. 2.528   d. 1.984   e. 4.291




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
# a. −1.6581   b. −3.1978   c. −3.4688   d. −1.4688   e. None of the Above




# 26. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.6000   b. 0.6250   c. 2.0800   d. 1.2000   e. None of the Above




# 27. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.4000   b. 0.6400   c. 0.8000   d. 1.1200   e. None of the Above




# 28. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −0.8750   b. 0.8750   c. 1.7500   d. 1.3125   e. None of the Above




# 29. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.1908   b. 0.6184   c. 0.4960   d. 0.2289   e. None of the Above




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
# a. 0.12233 percent   b. 0.04806 percent   c. 0.05938 percent   d. 0.08738 percent   e. 0.10311 percent




# 31. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.800, 3²).
#
# What is the value of the log-likelihood under this assumption?
# a. −3500   b. −3912   c. −3363   d. −3626   e. −4225




# 32. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.800, 3²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1404   b. 0.8295   c. 0.2302   d. 0.1194   e. 0.1705




# 33. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.800. What is the maximized value of the log-likelihood for this restricted model?
# a. −3363   b. −3912   c. −3626   d. −3500   e. −3988




# 34. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.800. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 262.7   b. 630.4   c. 446.5   d. 525.3   e. 565.3




# 35. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.800 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
