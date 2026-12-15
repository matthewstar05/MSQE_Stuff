# ECON 5021 Unit 4 Data Analysis: Practice A (free response)
# 20 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_A.r
# Self-made variant of the instructor's updated Unit 4 Data Analysis Sample: same question formats and function order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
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




# 2. Given the information above.
# What is the maximum likelihood estimate of α?




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 9.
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




# 7. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 2.9?




# 8. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 2.9?




# 9. Given the information above.
# What is the maximum likelihood estimate of θ?




# 10. This is the start of a multipart question. The information below pertains to question 10 to question 14.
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




# 11. Given the information above.
# What is the maximum likelihood estimate of λ?




# 12. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?




# 14. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 20.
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




# 16. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.500, 2²).
#
# What is the value of the log-likelihood under this assumption?




# 17. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.500, 2²). What is the estimated mixing probability π̂1 for this component?




# 18. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.500. What is the maximized value of the log-likelihood for this restricted model?




# 19. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.500. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?




# 20. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.500 using a likelihood ratio test?
