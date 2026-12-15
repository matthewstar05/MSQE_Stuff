# ECON 5021 Unit 3 Data Analysis: Practice B (self-made variant) - solution key
# Covers practice_exam3_mcq_B.r and practice_exam3_frq_B.r (same questions).
# MCQ: 1c 2e 3e 4b 5d 6e 7e 8d 9a 10b 11d 12c 13e 14e 15a
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Self-made variant; answers computed in R.
# Needs internet access to FRED (questions 8-15). FRED revisions can move the last digit.

# Syntax to memorize
#   BP auxiliary regression   u2 = resid(m)^2; lm(u2 ~ <same regressors>);  LM = n * R2_aux ~ chisq(K)
#   HC0 standard error        sqrt(vcovHC(m, type = "HC0")["age", "age"])        (sandwich)
#   fixed effects, cluster SE feols(y ~ x | fcode, data = dat, cluster = ~fcode)   (fixest); within R2: r2(fe, "wr2")
#   AR(1)                     n = length(y); lm(y[-1] ~ y[-n])
#   half-life                 log(0.5) / log(rho);  delta-method SE: |dh/drho| * se(rho), dh/drho = -log(0.5)/(rho*log(rho)^2)
#   long-run mean             alpha / (1 - rho)
#   HAC SE                    sqrt(vcovHAC(m)["x", "x"])                          (sandwich, Newey-West defaults)
#   residual ACF band         +/- qnorm(0.975) / sqrt(n)

library(wooldridge)
library(sandwich)
library(fixest)
library(fredr)
library(dplyr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

conclusion = function(p) {
  if (p > 0.10) "a" else if (p > 0.05) "b" else if (p > 0.01) "c" else if (p > 0.001) "d" else "e"
}

# ---- Q1-4: wage1, heteroskedasticity ----
dat = wooldridge::wage1
m = lm(wage ~ educ + exper + tenure + female, data = dat)

# Q1. R-squared from the OLS regression
round(summary(m)$r.squared, 4)   # (c)

# Q2. R-squared of the Breusch-Pagan auxiliary regression (squared residuals on the regressors)
u2 = resid(m)^2
new_data = if (!is.null(m$na.action)) dat[-m$na.action, ] else dat
aux = lm(u2 ~ educ + exper + tenure + female, data = cbind(new_data, u2 = u2))
round(summary(aux)$r.squared, 5)   # (e)

# Q3. BP test of homoskedasticity: LM = n * R2_aux, df = number of regressors
LM = nobs(aux) * summary(aux)$r.squared
p_bp = pchisq(LM, df = 4, lower.tail = FALSE)
c(LM = round(LM, 2), p = signif(p_bp, 3))   # (e)

# Q4. HC0 standard error for educ (no degrees-of-freedom adjustment)
round(sqrt(vcovHC(m, type = "HC0")["educ", "educ"]), 5)   # (b)

# ---- Q5-7: wagepan, worker fixed effects with worker-clustered SE ----
dat = wooldridge::wagepan
fe = feols(lwage ~ union + married + d81 + d82 + d83 + d84 + d85 + d86 + d87 | nr, data = dat, cluster = ~nr)

# Q5. Within-R-squared
round(r2(fe, "wr2"), 4)   # (d)

# Q6. worker-clustered standard error for union
ct = coeftable(fe)
round(ct["union", "Std. Error"], 4)   # None of the above   (e)

# Q7. H0: coefficient on union = 0 (clustered). fixest uses a t distribution with G - 1 df.
c(t = round(ct["union", "t value"], 2), p = signif(ct["union", "Pr(>|t|)"], 3))   # (e)

# ---- Q8-11: UNRATE, AR(1) ----
y = fredr("UNRATE", observation_start = as.Date("2000-01-01"), observation_end = as.Date("2026-10-01"), units = "lin")$value
n = length(y)
ar = lm(y[-1] ~ y[-n])
rho = unname(coef(ar)["y[-n]"]); alpha = unname(coef(ar)["(Intercept)"])
se_rho = summary(ar)$coefficients["y[-n]", "Std. Error"]

# Q8. OLS estimate of rho
round(rho, 4)   # (d)
paste0("n = ", sum(!is.na(y)), " non-missing observations")

# Q9. Half-life: rho^h = 0.5
h = log(0.5) / log(rho)
round(h, 4)   # (a)

# Q10. H0: h = 20.00. h is a nonlinear function of rho, so use the delta method:
#   se(h) = |dh/drho| * se(rho),  dh/drho = -log(0.5) / (rho * log(rho)^2)
se_h = abs(-log(0.5) / (rho * log(rho)^2)) * se_rho
t_h = (h - 20.00) / se_h
p_h = 2 * pt(-abs(t_h), df = df.residual(ar))
c(t = round(t_h, 2), p = signif(p_h, 3))   # (b)
#   Alternative: test the equivalent H0: rho = 0.5^(1/20.00) directly with the t-statistic for rho.
rho0 = 0.5^(1 / 20.00)
t_direct = (rho - rho0) / se_rho
p_direct = 2 * pt(-abs(t_direct), df = df.residual(ar))
c(t = round(t_direct, 2), p = signif(p_direct, 3), conclusion = conclusion(p_direct))   # alternative direct test on rho

# Q11. Unconditional mean alpha / (1 - rho)
round(alpha / (1 - rho), 3)   # (d)

# ---- Q12-15: HSN1F on PERMIT1, time-series regression ----
sold_data = fredr("HSN1F",
  observation_start = as.Date("2000-01-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(sold = value)

permits_data = fredr("PERMIT1",
  observation_start = as.Date("2000-01-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(permits = value)

dat = inner_join(sold_data, permits_data, by = "date")
m = lm(sold ~ permits, data = dat)
b = unname(coef(m)["permits"])

# Q12. Change in the outcome for a 10-percentage-point increase in permits growth
round(10 * b, 3)   # (c)

# Q13. t-statistic for H0: beta = 1 with conventional OLS SE
t_conv = (b - 1) / summary(m)$coefficients["permits", "Std. Error"]
round(t_conv, 3)   # None of the above   (e)

# Q14. Residual ACF: first positive lag inside +/- 1.96/sqrt(n)
ac = acf(resid(m), plot = FALSE, lag.max = 36)$acf[-1]
band = qnorm(0.975) / sqrt(nobs(m))
first = which(abs(ac) <= band)[1]
first   # (e)
paste0("band = +/- ", round(band, 4), ", lag-1 ACF = ", round(ac[1], 4))

# Q15. t-statistic for H0: beta = 1 with HAC SE (vcovHAC defaults: Newey-West, prewhitened)
t_hac = (b - 1) / sqrt(vcovHAC(m)["permits", "permits"])
round(t_hac, 3)   # (a)
(b - 1) / sqrt(NeweyWest(m, prewhite = FALSE)["permits", "permits"])   # HAC t without prewhitening
