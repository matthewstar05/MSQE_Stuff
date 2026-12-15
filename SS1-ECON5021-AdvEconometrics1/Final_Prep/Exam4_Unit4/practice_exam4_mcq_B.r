# ECON 5021 Unit 4 Data Analysis: Practice B (multiple choice)
# 13 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_B.r
# Self-made variant of the instructor's Unit 4 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 5.
# The following R code retrieves daily stock returns for JPMorgan Chase (JPM) from Yahoo
# Finance, expressed as percentage points. The sample covers June 01, 2022 through De-
# cember 14, 2026.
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
# a. 0.0940 percent   b. 0.1098 percent   c. 0.0815 percent   d. 0.1027 percent   e. 0.0756 percent




# 2. Given the information above.
# What is the maximum likelihood estimate of α?
# a. 0.0912   b. 0.1467   c. 0.1058   d. 0.1197   e. 0.1330




# 3. Given the information above.
# Assuming the return process is stationary, what is the estimated unconditional variance of
# daily stock returns?
# a. 2.235   b. 2.227   c. 2.549   d. 1.987   e. 2.403




# 4. Given the information above.
# On which trading day in the sample does the ARCH(1) model predict the highest conditional
# volatility?
# a. March 28, 2025   b. April 04, 2025   c. July 17, 2024   d. November 07, 2024   e. September 20, 2024




# 5. Given the information above.
# Using the last observed daily return in the sample, what is the predicted conditional standard
# deviation of the following trading day’s return?
# a. 1.402   b. 1.518   c. 1.295   d. 1.463   e. 1.377




# 6. This is the start of a multipart question. The information below pertains to question 6 to question 8.
# Suppose x is a continuous random variable with probability density function
#
#                     f (x|θ) = (θ × 5.0)x (θ−1) (1 − x θ )(5.0−1)
#
# You observe five independent observations of x:
#
#                           0.18    0.42    0.09    0.33    0.27
#
# Using these observations, answer the following question.
# Which of the following values of θ produces the largest log-likelihood?
# a. 1.2   b. 1.6   c. 2.0   d. 2.4   e. 0.9




# 7. Given the information above.
# What is the gradient of the log-likelihood evaluated at θ = 1.1?
# a. -4.7541   b. 3.9820   c. 5.2166   d. 4.7541   e. None of the Above




# 8. Given the information above.
# What is the maximum likelihood estimate of θ?
# a. 1.6125   b. 1.3877   c. 1.4938   d. 1.7402   e. None of the Above




# 9. This is the start of a multipart question. The information below pertains to question 9 to question 13.
# Many workers quit their job after a short period of time. You have data from 5 workers which
# represents the number of years they were employed in their first job that is provided below
#
#                   X = 1.2 0.35 0.62 0.18 0.95
#
# You assume that the years that individual i will be employed in their first job (xi ) can be
# represented by an exponential distribution with rate parameter λ, such that
#
#                                      f (xi |λ) = λe−λxi
#
# Given this model,
# What is the value of the log likelihood derived from these 5 observations if λ = 1.6?
# a. -2.4156   b. -3.2087   c. -2.9300   d. -3.5412   e. None of the Above




# 10. Given the information above.
# What is the maximum likelihood estimate of λ?
# a. 1.5152   b. 1.6667   c. 1.3889   d. 1.7423   e. None of the Above




# 11. Given the information above.
# What is the standard error of the maximum likelihood estimate of λ?
# a. 0.6124   b. 0.7498   c. 0.5871   d. 0.6776   e. None of the Above




# 12. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.1. Using the maximum likelihood estimates,
# what is the value of the z-statistic for this hypothesis test?
# a. 0.5489   b. 0.6127   c. 0.6834   d. 0.4915   e. None of the Above




# 13. Given the information above.
# Consider the null hypothesis that H0 : λ = 1.1. Using the maximum likelihood estimates,
# what is the p-value for the two-sided hypothesis test?
# a. 0.5401   b. 0.6125   c. 0.4877   d. 0.6033   e. None of the Above




