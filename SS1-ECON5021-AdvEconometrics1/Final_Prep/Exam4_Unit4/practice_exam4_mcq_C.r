# ECON 5021 Unit 4 Data Analysis: Practice C (multiple choice)
# 20 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_C.r
# Self-made variant of the instructor's updated Unit 4 Data Analysis Sample: same question formats and function order, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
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




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.3520   b. 0.2253   c. 0.2816   d. 0.4083   e. 0.1690




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 7.595   b. 10.836   c. 3.251   d. 12.158   e. 10.572




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. April 10, 2025   b. November 24, 2026   c. January 28, 2025   d. February 23, 2024   e. November 23, 2026




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 4.095   b. 3.251   c. 2.331   d. 2.842   e. 2.756




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 9.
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




# 7. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 2.6?
# a. −8.08   b. −12.63   c. −12.30   d. −8.20   e. −10.10




# 8. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 2.6?
# a. −1.3039   b. 0.6519   c. 1.3039   d. 1.8254   e. 1.4539




# 9. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.931   b. 2.382   c. 1.856   d. 3.368   e. 4.042




# 10. This is the start of a multipart question. The information below pertains to question 10 to question 14.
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




# 11. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 0.5886   b. 2.2087   c. 1.2743   d. 1.6990   e. None of the Above




# 12. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.2427   b. 0.4124   c. 0.8990   d. 0.4495   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 2. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. −0.4687   b. 0.4687   c. −1.2400   d. −0.7030   e. None of the Above




# 14. Given the information above.
# Consider the null hypothesis that H0 : λ = 2. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.3197   b. 0.3607   c. 0.6393   d. 0.8311   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 20.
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




# 16. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.400, 1.80²).
#
# What is the value of the log-likelihood under this assumption?
# a. −1887   b. −1795   c. −2142   d. −1928   e. −2313




# 17. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.400, 1.80²). What is the estimated mixing probability π̂1 for this component?
# a. 0.7898   b. 0.2102   c. 0.2838   d. 0.1472   e. 0.2602




# 18. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.400. What is the maximized value of the log-likelihood for this restricted model?
# a. −1795   b. −2142   c. −1887   d. −1928   e. −1736




# 19. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.400. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 133.4   b. 320.2   c. 226.8   d. 306.8   e. 266.8




# 20. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.400 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
