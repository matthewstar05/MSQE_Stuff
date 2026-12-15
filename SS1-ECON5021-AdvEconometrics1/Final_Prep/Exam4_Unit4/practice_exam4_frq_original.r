# ECON 5021 Unit 4 Data Analysis: Original sample (free response) - exam 26121400001
# 13 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_original.r
# Questions transcribed from Exercises/Unit 4 Data Analysis Sample v1.pdf (Canvas, Dec 14, 2026).

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
# The following R code retrieves daily stock returns for Goldman Sachs (GS) from Yahoo
# Finance, expressed as percentage points. The sample covers June 16, 2024 through De-
# cember 14, 2026.
#
# library(quantmod)
# library(dplyr)
#
# prices = getSymbols("GS",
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
#                     f (x|θ) = (θ × 4.3)x (θ−1) (1 − x θ )(4.3−1)
#
# You observe six independent observations of x:
#
#                           0.26    0.10    0.48    0.41    0.30    0.47
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?




# 7. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.3?




# 8. Given the information above.
# What is the maximum likelihood estimate of θ?




# 9. This is the start of a multipart question. The information below pertains to question 9 to question 13.
# Many workers quit their job after a short period of time. You have data from 7 workers which
# represents the number of years they were employed in their first job that is provided below
#
#                   X = 0.14 1.37 0.03 1.38 0.10 1.67 1.77
#
# You assume that the years that individual i will be employed in their first job (xi ) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 7 observations if λ = 1.21?




# 10. Given the information above.
# What is the maximum likelihood estimate of λ?




# 11. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?




# 12. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.4. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.4. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?




