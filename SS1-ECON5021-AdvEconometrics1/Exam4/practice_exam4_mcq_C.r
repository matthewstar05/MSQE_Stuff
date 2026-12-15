# ECON 5021 Unit 4 Data Analysis: Practice C (multiple choice)
# 13 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_C.r
# Self-made variant of the instructor's Unit 4 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
# The following R code retrieves daily stock returns for Amazon (AMZN) from Yahoo
# Finance, expressed as percentage points. The sample covers June 16, 2024 through De-
# cember 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("AMZN",
#   from = as.Date("2024-06-16"),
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
# a. 0.0491 percent   b. 0.0812 percent   c. 0.0747 percent   d. 0.0663 percent   e. 0.0905 percent




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.2987   b. 0.4126   c. 0.3345   d. 0.3891   e. 0.3615




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of
# daily stock returns?
# a. 4.627   b. 5.512   c. 4.903   d. 5.076   e. 5.348




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional
# volatility?
# a. August 03, 2026   b. April 10, 2025   c. April 04, 2025   d. November 07, 2024   e. July 31, 2026




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard
# deviation of the following trading day’s return?
# a. 1.889   b. 2.046   c. 1.752   d. 1.968   e. 2.151




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 8.
# Suppose x is a continuous random variable with probability density function
#
#                     f (x|θ) = (θ × 3.1)x (θ−1) (1 − x θ )(3.1−1)
#
# You observe eight independent observations of x:
#
#                           0.44    0.71    0.58    0.36    0.63    0.52    0.69    0.47
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 2.4   b. 3.0   c. 3.6   d. 4.2   e. 1.9




# 7. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 2.2?
# a. 1.8743   b. 2.3572   c. -2.3572   d. 3.0415   e. None of the Above




# 8. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 2.8956   b. 3.1042   c. 2.6731   d. 3.3418   e. None of the Above




# 9. This is the start of a multipart question. The information below pertains to question 9 to question 13.
# Many workers quit their job after a short period of time. You have data from 9 workers which
# represents the number of years they were employed in their first job that is provided below
#
#                   X = 0.08 0.55 1.42 0.31 0.9 2.05 0.12 0.66 1.1
#
# You assume that the years that individual i will be employed in their first job (xi ) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 9 observations if λ = 0.7?
# a. -8.2431   b. -7.6815   c. -8.9107   d. -7.2043   e. None of the Above




# 10. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.3905   b. 1.1264   c. 1.2517   d. 1.0853   e. None of the Above




# 11. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.4172   b. 0.4636   c. 0.3718   d. 0.3945   e. None of the Above




# 12. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.6. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 1.4027   b. 1.6893   c. 1.5620   d. 1.4771   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 0.6. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.1346   b. 0.1183   c. 0.0972   d. 0.1509   e. None of the Above




