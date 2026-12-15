# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Unit 3 Data Analysis: Practice C (multiple choice)
# 15 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_C.r
# Self-made variant of the instructor's Unit 3 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::k401ksubs









# Estimate the following OLS regression:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 fsizei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, fsize is family size, and e401k indicates eligibility for a
# 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1753   b. 0.1928   c. 0.1578   d. 0.1402   e. 0.1453




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.02750   b. 0.02115   c. 0.01753   d. 0.01481   e. 0.01798




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂1, without any degrees-
# of-freedom adjustment?
# a. 0.02630   b. 0.08373   c. 0.09345   d. 0.06579   e. None of the above




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The crime4 dataset contains observations on 90 North Carolina counties from 1981 to 1987.
# Load the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::crime4









# Consider the following regression for the logarithm of the county crime rate:
#
#     lcrmrteit = β0 +β1 lprbarrit +β2 lprbconvit +β3 lprbprisit +β4 lavgsenit +β5 lpolpcit +...+uit
#
# The variables lprbarr, lprbconv and lprbpris are the logarithms of the probabilities of arrest,
# conviction and prison, and lavgsen is the logarithm of the average sentence. The variable
# lpolpc is the logarithm of police per capita. The model also includes year indicators for 1983
# through 1987.
# The variable county identifies each county, which appears in multiple years. Estimate the
# model using county fixed effects, with standard errors clustered at the county level.
# What is the within-R 2 of the estimated model?
# a. 0.4990   b. 0.4339   c. 0.3688   d. 0.3254   e. 0.4839




# 6. What is the county-clustered standard error for the estimated coefficient on lpolpc?
# a. 0.0929   b. 0.1140   c. 0.0845   d. 0.0760   e. 0.1014




# 7. Consider the null hypothesis that the coefficient on lpolpc equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private
# fixed investment in the United States.

# library(fredr)
# fredr("FPIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2019-12-31"),
#        units = "pca")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.6399   b. 0.8111   c. 0.5333   d. 0.7111   e. 0.8533




# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 2.2359 quarters   b. 2.5326 quarters   c. 2.0326 quarters   d. 2.9325 quarters   e. 1.8294 quarters




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 1.37, where h is the half-life measured in quarters.
# What is the strongest conclusion we can draw from this hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 11. Given the information above.
# Assuming the AR(1) process is stationary and E(εt ) = 0,
#
#                           E(yt ) = α + ρE(yt−1 )
#
# What is the unconditional mean of the annualized quarterly growth rate of real private fixed
# investment?
# a. 3.068   b. 2.056   c. 2.812   d. 2.556   e. 2.045




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on housing starts growth and building permits
# growth in the South from FRED, both expressed as a percent change from 1 year ago, and
# merges the series by date. The sample covers January 01, 2000 through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# starts_data = fredr("HOUSTS",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(starts = value)
#
# permits_data = fredr("PERMITS",
#   observation_start = as.Date("2000-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(permits = value)
#
# dat = inner_join(starts_data, permits_data, by = "date")





# Using these data, estimate the time-series regression model
#
#                                  startst = α + βpermitst + εt
# where startst represents South housing starts growth and permitst represents South
# building permits growth.
# According to the OLS estimates, a 10-percentage-point increase in South building permits
# growth is associated with what change in South housing starts growth?
# a. 11.340 percentage points   b. 0.872 percentage points   c. 10.468 percentage points   d. 8.723 percentage points   e. 7.851 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −1.907   b. −4.178   c. −3.262   d. −3.814   e. None of the above




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 2   b. 1   c. 3   d. 5   e. 4




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −2.610   b. −4.078   c. −3.178   d. −3.962   e. None of the above
