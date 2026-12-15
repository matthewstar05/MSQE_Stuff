# ECON 5021 Unit 4 Data Analysis: Practice B (multiple choice)
# 20 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_B.r
# Self-made variant of the instructor's updated Unit 4 Data Analysis Sample: same question formats and function order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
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




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.1496   b. 0.1197   c. 0.0957   d. 0.1735   e. 0.0718




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 1.961   b. 1.492   c. 2.562   d. 2.227   e. 1.893




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. April 10, 2025   b. April 07, 2025   c. November 07, 2024   d. April 17, 2023   e. April 04, 2025




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.402   b. 1.775   c. 1.492   d. 1.612   e. 1.150




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 9.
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




# 7. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 4.4?
# a. −11.41   b. −17.83   c. −16.46   d. −14.26   e. −12.36




# 8. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 4.4?
# a. −0.2701   b. −0.7563   c. −0.3902   d. −0.6602   e. −0.5402




# 9. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 3.576   b. 3.068   c. 2.528   d. 1.984   e. 4.291




# 10. This is the start of a multipart question. The information below pertains to question 10 to question 14.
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




# 11. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.6000   b. 0.6250   c. 2.0800   d. 1.2000   e. None of the Above




# 12. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.4000   b. 0.6400   c. 0.8000   d. 1.1200   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −0.8750   b. 0.8750   c. 1.7500   d. 1.3125   e. None of the Above




# 14. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.9. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.1908   b. 0.6184   c. 0.4960   d. 0.2289   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 20.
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




# 16. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.800, 3²).
#
# What is the value of the log-likelihood under this assumption?
# a. −3500   b. −3912   c. −3363   d. −3626   e. −4225




# 17. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.800, 3²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1404   b. 0.8295   c. 0.2302   d. 0.1194   e. 0.1705




# 18. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.800. What is the maximized value of the log-likelihood for this restricted model?
# a. −3363   b. −3912   c. −3626   d. −3500   e. −3988




# 19. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.800. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 262.7   b. 630.4   c. 446.5   d. 525.3   e. 565.3




# 20. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.800 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
