# FRED setup so the fredr calls in this file run
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Practice A (self-made) (multiple choice)
# 35 questions total: Part A (Q1-15, Unit 3 Time Series) + Part C (Q16-35, Unit 4 Maximum Likelihood).
# Type each commented code block on the blank lines under it, then write code for each question.
# Note: In Part C (Q16-20), load library(dplyr) BEFORE calling lag(returns) — stats::lag does not shift numeric vectors.
# Key: practice_final_da_solutions_A.r

# ============================================================================
# PART A (Unit 3): Time Series & LRM Extensions  --  Questions 1-15
# ============================================================================

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package, and keep only individuals aged 35 or older
# (age >= 35):
#
# library(wooldridge)
# dat = wooldridge::k401ksubs
# dat = subset(dat, age >= 35)









# Estimate the following OLS regression:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 malei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, male is an indicator for being male, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1860   b. 0.1522   c. 0.1353   d. 0.1691   e. 0.2114




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01609   b. 0.02798   c. 0.02298   d. 0.01691   e. 0.02987




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂2, without any degrees-
# of-freedom adjustment?
# a. 0.15323   b. 0.14046   c. 0.12769   d. 0.13413   e. 0.10660




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The jtrain dataset contains observations on manufacturing firms from 1987 to 1989. Load
# the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::jtrain









# Consider the following regression for the logarithm of the firm’s scrap rate:
#
#     log(scrapi) = β0 +β1 d88i +β2 d89i +β3 granti +β4 grant_1i +ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.2312   b. 0.1709   c. 0.1508   d. 0.2010   e. 0.2171




# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1434   b. 0.1148   c. 0.1578   d. 0.1004   e. 0.1721




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private
# nonresidential fixed investment in the United States.

# library(fredr)
# fredr("PNFIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2025-12-31"),
#        units = "pca")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.4816   b. 0.3612   c. 0.4334   d. 0.5298   e. 0.3816




# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 1.0435 quarters   b. 1.4487 quarters   c. 0.7589 quarters   d. 1.3687 quarters   e. 0.9487 quarters




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 1.45, where h is the half-life measured in quarters.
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
# What is the unconditional mean of the annualized quarterly growth rate of real private
# nonresidential fixed investment?
# a. 4.246   b. 4.632   c. 4.360   d. 3.860   e. 3.360




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on housing starts growth and building permits
# growth in the Midwest from FRED, both expressed as a percent change from 1 year ago, and
# merges the series by date. The sample covers January 01, 2005 through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# starts_data = fredr("HOUSTMW",
#   observation_start = as.Date("2005-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(starts = value)
#
# permits_data = fredr("PERMITMW",
#   observation_start = as.Date("2005-01-01"),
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
# where startst represents Midwest housing starts growth and permitst represents Midwest
# building permits growth.
# According to the OLS estimates, a 10-percentage-point increase in Midwest building permits
# growth is associated with what change in Midwest housing starts growth?
# a. 8.785 percentage points   b. 10.542 percentage points   c. 7.028 percentage points   d. 7.907 percentage points   e. 11.421 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −1.878   b. −1.633   c. −0.833   d. −2.123   e. −2.633




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 5   b. 7   c. 4   d. 1   e. 2




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −2.561   b. −1.210   c. −1.489   d. −1.861   e. −2.326


# ============================================================================
# PART C (Unit 4): Maximum Likelihood Estimation  --  Questions 16-35
# ============================================================================

# 16. This is the start of a multipart question. The information below pertains to question 16 to question 20.
# The following R code retrieves daily stock returns for Microsoft (MSFT) from Yahoo Finance, expressed as percentage points. The sample covers January 03, 2023 through December 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("MSFT",
#   from = as.Date("2023-01-03"),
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
# a. 0.07872 percent   b. 0.08646 percent   c. 0.08322 percent   d. 0.10819 percent   e. 0.06242 percent




# 17. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.0821   b. 0.0526   c. 0.0953   d. 0.0657   e. 0.0394




# 18. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 2.825   b. 2.639   c. 1.681   d. 3.248   e. 2.401




# 19. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. January 30, 2026   b. April 10, 2025   c. May 02, 2025   d. April 27, 2023   e. July 31, 2026




# 20. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.874   b. 1.629   c. 1.681   d. 1.336   e. 2.118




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
#                           2.104   4.512   1.037   5.286   0.663   3.418
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 2.41   b. 2.78   c. 3.12   d. 3.55   e. 3.97




# 22. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 2.9?
# a. −9.33   b. −11.66   c. −14.58   d. −13.86   e. −9.76




# 23. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 2.9?
# a. 0.6341   b. −0.6341   c. 0.3170   d. 0.8877   e. 0.7841




# 24. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.837   b. 2.344   c. 1.879   d. 3.978   e. 3.315




# 25. This is the start of a multipart question. The information below pertains to question 25 to question 29.
# Many workers quit their job after a short period of time. You have data from 6 workers which represents the number of years they were employed in their first job that is provided below
#
#                           X = 0.12 0.45 0.03 1.10 0.62 0.27
#
# You assume that the years that individual i will be employed in their first job (xi ) can be represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 6 observations if λ = 0.75?
# a. −2.5680   b. −4.9526   c. −3.6686   d. −4.7686   e. None of the Above




# 26. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 0.4317   b. 2.3166   c. 3.0116   d. 1.7375   e. None of the Above




# 27. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.3861   b. 0.8944   c. 1.3240   d. 0.9457   e. None of the Above




# 28. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −1.1807   b. 2.8920   c. 1.7710   d. 1.4807   e. None of the Above




# 29. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.1189   b. 0.7623   c. 0.2377   d. 0.3091   e. None of the Above




# 30. This is the start of a multipart question. The information below pertains to question 30 to question 35.
# The following R code retrieves daily returns for Financial Select Sector SPDR Fund (XLF) from Yahoo Finance, expressed as percentage points. The sample covers December 22, 2021 through December 15, 2026.
#
# library(quantmod)
# prices = getSymbols("XLF",
#   from = as.Date("2021-12-22"),
#   to = as.Date("2026-12-15"),
#   auto.assign = FALSE)
#
# returns = 100*as.vector(dailyReturn(Ad(prices)))
# n = length(returns)
# returns = returns[2:n]
#








# Suppose we model daily XLF returns, rt , using a mixture of two normal distributions. We know that the first component has mean µ1 = −0.500 and standard deviation σ1 = 2, but its mixing probability π1 is unknown. Specifically,
#
#                     rt ∼ π1 N(−0.500, 2²) + π2 N(µ2 , σ2 2 ),
#
# where π1 + π2 = 1.
# What is the sample average daily return for XLF?
# a. 0.03951 percent   b. 0.05531 percent   c. 0.02173 percent   d. 0.07451 percent   e. 0.01151 percent




# 31. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.500, 2²).
#
# What is the value of the log-likelihood under this assumption?
# a. −1948   b. −1878   c. −2040   d. −2265   e. −2446




# 32. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.500, 2²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1821   b. 0.1423   c. 0.8179   d. 0.2458   e. 0.1275




# 33. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.500. What is the maximized value of the log-likelihood for this restricted model?
# a. −1878   b. −2265   c. −2040   d. −1948   e. −1836




# 34. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.500. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 161.4   b. 387.3   c. 274.3   d. 362.8   e. 322.8




# 35. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.500 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
