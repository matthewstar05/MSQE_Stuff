# ECON 5021 Unit 4 Data Analysis: Original sample (multiple choice) - exam 26121400001
# 20 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_original.r
# Questions transcribed from Exercises/Unit 4 Data Analysis Sample v1.pdf (updated version compiled Dec 15, 2026, 12:26 PM PT).

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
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




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.3091   b. 0.3445   c. 0.1655   d. 0.3973   e. 0.2748




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of daily stock returns?
# a. 3.249   b. 2.990   c. 1.714   d. 2.168   e. 1.909




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional volatility?
# a. January 16, 2025   b. October 21, 2025   c. November 04, 2026   d. June 16, 2026   e. April 10, 2025




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard deviation of the following trading day’s return?
# a. 1.445   b. 1.257   c. 1.549   d. 0.843   e. 0.997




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
#                           3.772   0.790   0.861   3.351   3.930   6.878
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 1.703   b. 2.147   c. 2.353   d. 2.649   e. 3.36




# 7. Given the information above.
# What is the value of the log-likelihood evaluated at θ = 3.6?
# a. −9.95   b. −7.94   c. −12.50   d. −6.58   e. −18.59




# 8. Given the information above.
# What is the derivative of the log-likelihood evaluated at θ = 3.6?
# a. 0.3433   b. 0.2532   c. 0.1318   d. 0.2733   e. 0.1958




# 9. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 3.535   b. 5.471   c. 4.434   d. 3.864   e. 5.019




# 10. This is the start of a multipart question. The information below pertains to question 10 to question 14.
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




# 11. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.6584   b. 2.6510   c. 2.8510   d. 2.1097   e. None of the Above




# 12. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.4851   b. 0.9435   c. 0.5892   d. 0.8534   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates, what is the value of the z-statistic for this hypothesis test?
# a. 0.7501   b. 0.7163   c. 0.8637   d. 0.5608   e. None of the Above




# 14. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates, what is the p-value for the two-sided hypothesis test?
# a. 0.2964   b. 0.3371   c. 0.7213   d. 0.3669   e. None of the Above




# 15. This is the start of a multipart question. The information below pertains to question 15 to question 20.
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




# 16. Given the information above.
# Assume that all observed returns come from the normal distribution
#
#                                  rt ∼ N(−0.677, 2.85²).
#
# What is the value of the log-likelihood under this assumption?
# a. −2954   b. −2863   c. −3203   d. −3097   e. −2698




# 17. Given the information above.
# Maximize the log-likelihood for the two-component normal mixture, assuming that the first component has distribution N(−0.677, 2.85²). What is the estimated mixing probability π̂1 for this component?
# a. 0.1659   b. 0.0785   c. 0.1204   d. 0.0896   e. 0.0636




# 18. Given the information above.
# Re-estimate the model imposing the restriction µ2 = −0.677. What is the maximized value of the log-likelihood for this restricted model?
# a. −3474   b. −2919   c. −2268   d. −2696   e. −2476




# 19. Given the information above.
# Consider the null hypothesis H0 : µ2 = −0.677. The likelihood ratio test statistic is
#
#                               LR = 2(LL(θ̂ur ) − LL(θ̂r )) ∼ χ21 ,
#
# where θ̂ur and θ̂r are the unrestricted and restricted maximum likelihood estimates, respectively.
# What is the value of the likelihood ratio test statistic?
# a. 181.0   b. 319.2   c. 361.8   d. 454.3   e. 213.8




# 20. Given the information above.
# What is the most stringent significance level at which we can reject the null hypothesis H0 : µ2 = −0.677 using a likelihood ratio test?
# a. We cannot reject the null hypothesis at the 10% significance level.   b. We can reject the null hypothesis at the 10% significance level, but not at 5%.   c. We can reject the null hypothesis at the 5% significance level, but not at 1%.   d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.   e. We can reject the null hypothesis at the 0.1% significance level.
