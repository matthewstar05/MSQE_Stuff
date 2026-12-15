# ECON 5021 Unit 3 Data Analysis: Original sample (26121300001) - solution key
# Covers practice_exam3_mcq_original.r and practice_exam3_frq_original.r (same questions).
# MCQ: 1d 2d 3e 4e 5c 6c 7c 8c 9e 10c 11a 12e 13e 14c 15e
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Key by the assistant, not the instructor: no official key was posted for the sample.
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

# ---- Q1-4: k401ksubs, heteroskedasticity ----
dat = wooldridge::k401ksubs
m = lm(nettfa ~ inc + age + male + e401k, data = dat)

# Q1. R-squared from the OLS regression
round(summary(m)$r.squared, 4)   # (d)

# Q2. R-squared of the Breusch-Pagan auxiliary regression (squared residuals on the regressors)
u2 = resid(m)^2
new_data = if (!is.null(m$na.action)) dat[-m$na.action, ] else dat
aux = lm(u2 ~ inc + age + male + e401k, data = cbind(new_data, u2 = u2))
round(summary(aux)$r.squared, 5)   # (d)

# Q3. BP test of homoskedasticity: LM = n * R2_aux, df = number of regressors
LM = nobs(aux) * summary(aux)$r.squared
p_bp = pchisq(LM, df = 4, lower.tail = FALSE)
c(LM = round(LM, 2), p = signif(p_bp, 3))   # (e)

# Q4. HC0 standard error for age (no degrees-of-freedom adjustment)
round(sqrt(vcovHC(m, type = "HC0")["age", "age"]), 5)   # None of the above: compare with the listed options; conventional SE = 0.05942   (e)

# ---- Q5-7: jtrain, firm fixed effects with firm-clustered SE ----
dat = wooldridge::jtrain
fe = feols(log(scrap) ~ d88 + d89 + grant + grant_1 + log(sales) + log(employ) | fcode, data = dat, cluster = ~fcode)

# Q5. Within-R-squared
round(r2(fe, "wr2"), 4)   # (c)

# Q6. firm-clustered standard error for grant
ct = coeftable(fe)
round(ct["grant", "Std. Error"], 4)   # (c)

# Q7. H0: coefficient on grant = 0 (clustered). fixest uses a t distribution with G - 1 df.
c(t = round(ct["grant", "t value"], 2), p = signif(ct["grant", "Pr(>|t|)"], 3))   # (c)

# ---- Q8-11: FPIC1, AR(1) ----
y = fredr("FPIC1", observation_start = as.Date("2007-01-01"), observation_end = as.Date("2025-12-31"), units = "pca")$value
n = length(y)
ar = lm(y[-1] ~ y[-n])
rho = unname(coef(ar)["y[-n]"]); alpha = unname(coef(ar)["(Intercept)"])
se_rho = summary(ar)$coefficients["y[-n]", "Std. Error"]

# Q8. OLS estimate of rho
round(rho, 4)   # (c)
paste0("n = ", sum(!is.na(y)), " non-missing observations")

# Q9. Half-life: rho^h = 0.5
h = log(0.5) / log(rho)
round(h, 4)   # None of the above   (e)

# Q10. H0: h = 1.37. h is a nonlinear function of rho, so use the delta method:
#   se(h) = |dh/drho| * se(rho),  dh/drho = -log(0.5) / (rho * log(rho)^2)
se_h = abs(-log(0.5) / (rho * log(rho)^2)) * se_rho
t_h = (h - 1.37) / se_h
p_h = 2 * pt(-abs(t_h), df = df.residual(ar))
c(t = round(t_h, 2), p = signif(p_h, 3))   # (c)
#   Alternative: test the equivalent H0: rho = 0.5^(1/1.37) directly with the t-statistic for rho.
rho0 = 0.5^(1 / 1.37)
t_direct = (rho - rho0) / se_rho
p_direct = 2 * pt(-abs(t_direct), df = df.residual(ar))
c(t = round(t_direct, 2), p = signif(p_direct, 3), conclusion = conclusion(p_direct))   # alternative direct test on rho
#   The delta-method test gives (c); the direct test on rho gives (b). The key uses the delta method,
#   because the hypothesis is stated about h. No official key is available to confirm this.

# Q11. Unconditional mean alpha / (1 - rho)
round(alpha / (1 - rho), 3)   # (a)

# ---- Q12-15: HOUST on PERMIT, time-series regression ----
starts_data = fredr("HOUST",
  observation_start = as.Date("2012-05-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(starts = value)

permits_data = fredr("PERMIT",
  observation_start = as.Date("2012-05-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(permits = value)

dat = inner_join(starts_data, permits_data, by = "date")
m = lm(starts ~ permits, data = dat)
b = unname(coef(m)["permits"])

# Q12. Change in the outcome for a 10-percentage-point increase in permits growth
round(10 * b, 3)   # (e)

# Q13. t-statistic for H0: beta = 1 with conventional OLS SE
t_conv = (b - 1) / summary(m)$coefficients["permits", "Std. Error"]
round(t_conv, 3)   # None of the above   (e)

# Q14. Residual ACF: first positive lag inside +/- 1.96/sqrt(n)
ac = acf(resid(m), plot = FALSE, lag.max = 36)$acf[-1]
band = qnorm(0.975) / sqrt(nobs(m))
first = which(abs(ac) <= band)[1]
first   # (c)
paste0("band = +/- ", round(band, 4), ", lag-1 ACF = ", round(ac[1], 4))

# Q15. t-statistic for H0: beta = 1 with HAC SE (vcovHAC defaults: Newey-West, prewhitened)
t_hac = (b - 1) / sqrt(vcovHAC(m)["permits", "permits"])
round(t_hac, 3)   # None of the above   (e)
(b - 1) / sqrt(NeweyWest(m, prewhite = FALSE)["permits", "permits"])   # HAC t without prewhitening
