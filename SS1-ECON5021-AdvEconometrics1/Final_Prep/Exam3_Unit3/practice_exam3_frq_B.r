# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Unit 3 Data Analysis: Practice B (free response)
# 15 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_B.r
# Self-made variant of the instructor's Unit 3 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The wage1 dataset contains observations on wages of workers in the United States. Load the
# data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::wage1









# Estimate the following OLS regression:
#
#     wagei = β0 + β1 educi + β2 experi + β3 tenurei + β4 femalei + ui
#
# The dependent variable wage measures average hourly earnings. The variable educ measures
# years of education, exper is years of potential experience, tenure is years with the current
# employer, and female is an indicator for being female.
# What is the R 2 from the OLS regression above?




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1, without any degrees-
# of-freedom adjustment?




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The wagepan dataset contains observations on 545 young men followed from 1980 to 1987.
# Load the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::wagepan









# Consider the following regression for the logarithm of the hourly wage:
#
#     lwageit = β0 +β1 unionit +β2 marriedit +β3 d81t +...+β9 d87t +uit
#
# The variable union indicates whether the worker’s wage is set by a union contract, and
# married indicates whether the worker is married. The variables d81 to d87 are year
# indicators.
# The variable nr identifies each worker, who appears in multiple years. Estimate the model
# using worker fixed effects, with standard errors clustered at the worker level.
# What is the within-R 2 of the estimated model?




# 6. What is the worker-clustered standard error for the estimated coefficient on union?




# 7. Consider the null hypothesis that the coefficient on union equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the monthly civilian unemployment rate in the United States.

# library(fredr)
# fredr("UNRATE",
#        observation_start = as.Date("2000-01-01"),
#        observation_end = as.Date("2026-10-01"),
#        units = "lin")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?




# 9. Given the information above.
# The half-life of a shock is the number of months h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 20.00, where h is the half-life measured in months.
# What is the strongest conclusion we can draw from this hypothesis test?




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt ) = 0,
#
#                           E(yt ) = α + ρE(yt−1 )
#
# What is the unconditional mean of the monthly civilian unemployment rate?




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on new one-family houses sold (growth) and
# building permits for one-unit structures (growth) from FRED, both expressed as a percent
# change from 1 year ago, and merges the series by date. The sample covers January 01, 2000
# through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# sold_data = fredr("HSN1F",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(sold = value)
#
# permits_data = fredr("PERMIT1",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(permits = value)
#
# dat = inner_join(sold_data, permits_data, by = "date")





# Using these data, estimate the time-series regression model
#
#                                  soldt = α + βpermitst + εt
# where soldt represents the growth in new one-family houses sold and permitst represents
# the growth in building permits for one-unit structures.
# According to the OLS estimates, a 10-percentage-point increase in one-unit building permits
# growth is associated with what change in the growth of new one-family houses sold?




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
