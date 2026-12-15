# ECON 5021 Unit 4 Data Analysis: Practice A (free response)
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




# 2. Given the information above.
# What is the maximum likelihood estimate of α?




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of
# daily stock returns?




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional
# volatility?




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard
# deviation of the following trading day’s return?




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




# 7. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.6?




# 8. Given the information above.
# What is the maximum likelihood estimate of θ?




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




# 10. Given the information above.
# What is the maximum likelihood estimate of λ?




# 11. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?




# 12. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.5. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?




