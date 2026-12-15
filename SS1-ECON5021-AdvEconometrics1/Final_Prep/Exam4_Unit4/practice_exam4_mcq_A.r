# ECON 5021 Unit 4 Data Analysis: Practice A (multiple choice)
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
# a. 0.07872 percent   b. 0.08646 percent   c. 0.08322 percent   d. 0.10819 percent   e. 0.06242 percent




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.0821   b. 0.0526   c. 0.0953   d. 0.0657   e. 0.0394




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 2.825   b. 2.639   c. 1.681   d. 3.248   e. 2.401




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. January 30, 2026   b. April 10, 2025   c. May 02, 2025   d. April 27, 2023   e. July 31, 2026




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.874   b. 1.629   c. 1.681   d. 1.336   e. 2.118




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
# a. 2.41   b. 2.78   c. 3.12   d. 3.55   e. 3.97




# 7. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 2.9?
# a. −9.33   b. −11.66   c. −14.58   d. −13.86   e. −9.76




# 8. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 2.9?
# a. 0.6341   b. −0.6341   c. 0.3170   d. 0.8877   e. 0.7841




# 9. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.837   b. 2.344   c. 1.879   d. 3.978   e. 3.315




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
# a. −2.5680   b. −4.9526   c. −3.6686   d. −4.7686   e. None of the Above




# 11. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 0.4317   b. 2.3166   c. 3.0116   d. 1.7375   e. None of the Above




# 12. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.3861   b. 0.8944   c. 1.3240   d. 0.9457   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −1.1807   b. 2.8920   c. 1.7710   d. 1.4807   e. None of the Above




# 14. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.2. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.1189   b. 0.7623   c. 0.2377   d. 0.3091   e. None of the Above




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
# a. 0.03951 percent   b. 0.05531 percent   c. 0.02173 percent   d. 0.07451 percent   e. 0.01151 percent




# 16. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.500, 2²).
#
# What is the value of the log-likelihood under this assumption?
# a. −1948   b. −1878   c. −2040   d. −2265   e. −2446




# 17. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.500, 2²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1821   b. 0.1423   c. 0.8179   d. 0.2458   e. 0.1275




# 18. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.500. What is the maximized value of the log-likelihood for this restricted model?
# a. −1878   b. −2265   c. −2040   d. −1948   e. −1836




# 19. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.500. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 161.4   b. 387.3   c. 274.3   d. 362.8   e. 322.8




# 20. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.500 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
