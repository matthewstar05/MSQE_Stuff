# FRED setup so the fredr calls in this file run (added Dec 15, 2026)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

# ECON 5021 Unit 3 Data Analysis: Practice A (multiple choice)
# 15 questions. Type each commented code block on the blank lines under it,
# then write the code that answers each question. Key: practice_solutions_A.r
# Self-made variant of the instructor's Unit 3 Data Analysis Sample: same question formats, different data and answers.

# 1. This is the start of a multipart question. The information below pertains to question 1 to question 4.
# The k401ksubs dataset contains observations on individual financial wealth. Load the data
# into R using the wooldridge package, and keep only individuals aged 35 or older
# (age >= 35):
#
# library(wooldridge)
# dat = wooldridge::k401ksubs
# dat = subset(dat, age >= 35)









# Estimate the following OLS regression:
#
#     nettfai = β0 + β1 inci + β2 agei + β3 malei + β4 e401ki + ui
#
# The dependent variable nettfa measures net financial assets. The variable inc measures
# income, age is the individual’s age, male is an indicator for being male, and e401k indicates
# eligibility for a 401(k) plan.
# What is the R 2 from the OLS regression above?
# a. 0.1860   b. 0.1522   c. 0.1353   d. 0.1691   e. 0.2114




# 2. Consider the Breusch-Pagan test for heteroskedasticity in the OLS regression above. What
# is the R 2 from the auxiliary regression used to construct the Breusch-Pagan test statistic?
# Hint: If the original regression omits observations due to missing values, you must remove
# those observations before estimating the auxiliary regression. Check whether na.action
# appears in names(lm_output). If it does, use new_data = old_data[-lm_output$na.action,
# ] to remove the omitted observations.
# a. 0.01609   b. 0.02798   c. 0.02298   d. 0.01691   e. 0.02987




# 3. Consider the null hypothesis of homoskedasticity. What is the strongest conclusion we can
# draw using the Breusch-Pagan test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 4. What is the heteroskedasticity-consistent standard error (HC0) for β̂2, without any degrees-
# of-freedom adjustment?
# a. 0.15323   b. 0.14046   c. 0.12769   d. 0.13413   e. 0.10660




# 5. This is the start of a multipart question. The information below pertains to question 5 to question 7.
# The jtrain dataset contains observations on manufacturing firms from 1987 to 1989. Load
# the data into R using the wooldridge package:
#
# library(wooldridge)
# dat = wooldridge::jtrain









# Consider the following regression for the logarithm of the firm’s scrap rate:
#
#     log(scrapi) = β0 +β1 d88i +β2 d89i +β3 granti +β4 grant_1i +ui
#
# The variables d88 and d89 are indicator variables for 1988 and 1989, respectively. The
# variable grant indicates whether the firm received a job-training grant in the current year,
# while grant_1 indicates whether it received a grant in the previous year.
# The variable fcode identifies each firm, which may appear in multiple years. Estimate the
# model using firm fixed effects, with standard errors clustered at the firm level.
# What is the within-R 2 of the estimated model?
# a. 0.2312   b. 0.1709   c. 0.1508   d. 0.2010   e. 0.2171




# 6. What is the firm-clustered standard error for the estimated coefficient on grant?
# a. 0.1434   b. 0.1148   c. 0.1578   d. 0.1004   e. 0.1721




# 7. Consider the null hypothesis that the coefficient on grant equals zero. What is the strongest
# conclusion we can draw from the hypothesis test?
# a. We cannot reject the null hypothesis at the 10% significance level.
# b. We can reject the null hypothesis at the 10% significance level, but not at 5%.
# c. We can reject the null hypothesis at the 5% significance level, but not at 1%.
# d. We can reject the null hypothesis at the 1% significance level, but not at 0.1%.
# e. We can reject the null hypothesis at the 0.1% significance level.




# 8. This is the start of a multipart question. The information below pertains to question 8 to question 11.
# The following code retrieves the annualized quarterly percentage growth rate of real private
# nonresidential fixed investment in the United States.

# library(fredr)
# fredr("PNFIC1",
#        observation_start = as.Date("2007-01-01"),
#        observation_end = as.Date("2025-12-31"),
#        units = "pca")








# Estimate the following AR(1) model using these data:
#
#                       yt = α + ρyt−1 + εt
#
# What is the OLS estimate of ρ?
# a. 0.4816   b. 0.3612   c. 0.4334   d. 0.5298   e. 0.3816




# 9. Given the information above.
# The half-life of a shock is the number of quarters h required for the effect of the shock to
# decrease by half:
#
#                                           ρh = 0.5
#
# What is the estimated half-life?
# a. 1.0435 quarters   b. 1.4487 quarters   c. 0.7589 quarters   d. 1.3687 quarters   e. 0.9487 quarters




# 10. Given the information above.
# Consider the null hypothesis H0 : h = 1.45, where h is the half-life measured in quarters.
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
# What is the unconditional mean of the annualized quarterly growth rate of real private
# nonresidential fixed investment?
# a. 4.246   b. 4.632   c. 4.360   d. 3.860   e. 3.360




# 12. This is the start of a multipart question. The information below pertains to question 12 to question 15.
# The following R code retrieves monthly data on housing starts growth and building permits
# growth in the Midwest from FRED, both expressed as a percent change from 1 year ago, and
# merges the series by date. The sample covers January 01, 2005 through October 01, 2026.

# library(fredr)
# library(dplyr)
#
# starts_data = fredr("HOUSTMW",
#   observation_start = as.Date("2005-01-01"),
#   observation_end = as.Date("2026-10-01"),
#   frequency = "m",
#   units = "pc1") %>%
#   select(date, value) %>%
#   rename(starts = value)
#
# permits_data = fredr("PERMITMW",
#   observation_start = as.Date("2005-01-01"),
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
# where startst represents Midwest housing starts growth and permitst represents Midwest
# building permits growth.
# According to the OLS estimates, a 10-percentage-point increase in Midwest building permits
# growth is associated with what change in Midwest housing starts growth?
# a. 8.785 percentage points   b. 10.542 percentage points   c. 7.028 percentage points   d. 7.907 percentage points   e. 11.421 percentage points




# 13. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using con-
# ventional OLS standard errors, assuming the disturbances are homoskedastic and serially
# uncorrelated?
# a. −1.878   b. −1.633   c. −0.833   d. −2.123   e. −2.633




# 14. Given the information above.
# Compute the autocorrelation function (ACF) of the OLS residuals. What is the first positive
# lag at which the sample autocorrelation falls within the 95% confidence interval around
# zero?
# a. 5   b. 7   c. 4   d. 1   e. 2




# 15. Given the information above.
# Consider the null hypothesis H0 : β = 1. What is the t-statistic for this hypothesis using
# heteroskedasticity and autocorrelation consistent (HAC) standard errors?
# a. −2.561   b. −1.210   c. −1.489   d. −1.861   e. −2.326
