# ECON 5021 Unit 4 Data Analysis: Practice A (multiple choice)
# 13 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_A.r
# Self-made variant of the instructor's Unit 4 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
# The following R code retrieves daily stock returns for Apple (AAPL) from Yahoo
# Finance, expressed as percentage points. The sample covers January 03, 2023 through De-
# cember 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("AAPL",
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








# Consider the following ARCH(1) model for daily stock returns:
#
#                                 rt = µ + εt ,
#                                 εt ∼ N(0, σt2 ),
#                                σt2 = ω + αε2t−1 ,
#
# where µ is the expected daily return, σt2 is the conditional variance, ω > 0, and 0 < α < 1.
# Estimate the parameters of this ARCH(1) model by maximum likelihood using the data you
# constructed.
# What is the average return in the sample you constructed?
# a. 0.1424 percent   b. 0.1147 percent   c. 0.0982 percent   d. 0.1261 percent   e. 0.1053 percent




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.2541   b. 0.1987   c. 0.3126   d. 0.2255   e. 0.2804




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of
# daily stock returns?
# a. 2.607   b. 3.142   c. 2.568   d. 2.215   e. 2.884




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional
# volatility?
# a. November 07, 2024   b. April 04, 2025   c. April 10, 2025   d. August 05, 2024   e. March 10, 2023




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard
# deviation of the following trading day’s return?
# a. 1.612   b. 1.319   c. 1.553   d. 1.466   e. 1.701




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 8.
# Suppose x is a continuous random variable with probability density function
#
#                     f (x|θ) = (θ × 2.5)x (θ−1) (1 − x θ )(2.5−1)
#
# You observe seven independent observations of x:
#
#                           0.62    0.35    0.71    0.55    0.48    0.66    0.59
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 3.2   b. 1.8   c. 2.6   d. 2.1   e. 3.8




# 7. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.6?
# a. 3.5418   b. -4.2276   c. 4.2276   d. 5.1023   e. None of the Above




# 8. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.7511   b. 2.6034   c. 3.0157   d. 2.4870   e. None of the Above




# 9. This is the start of a multipart question. The information below pertains to question 9 to question 13.
# Many workers quit their job after a short period of time. You have data from 8 workers which
# represents the number of years they were employed in their first job that is provided below
#
#                   X = 0.32 1.05 0.48 2.1 0.77 0.21 1.36 0.64
#
# You assume that the years that individual i will be employed in their first job (xi ) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 8 observations if λ = 0.9?
# a. -7.0799   b. -6.4132   c. -7.8456   d. -8.1204   e. None of the Above




# 10. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.0389   b. 1.1544   c. 1.2701   d. 0.9876   e. None of the Above




# 11. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.3847   b. 0.4512   c. 0.4081   d. 0.3325   e. None of the Above




# 12. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. -0.9124   b. -0.8468   c. -0.7015   d. -0.7789   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.3528   b. 0.4416   c. 0.3971   d. 0.4830   e. None of the Above




