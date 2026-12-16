# ECON 5021 Final Data Analysis (Consolidated Part A + Part C): Practice A (self-made) - solution key
# Covers practice_final_da_mcq_A.r and practice_final_da_frq_A.r (same 35 questions).
# MCQ Part A (Q1-15):  1d 2c 3e 4c 5d 6a 7b 8a 9e 10b 11d 12a 13b 14e 15d
# MCQ Part C (Q16-35): 16c 17d 18a 19e 20b 21c 22b 23a 24e 25c 26b 27d 28e 29c 30a 31d 32a 33c 34e 35e
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Key by the assistant, not the instructor: no official key was posted for the samples.
# Needs internet access to FRED (Q8-15) and Yahoo Finance (Q16-20, Q30-35).

# Syntax to memorize (Part A: Q1-15)
#   BP auxiliary regression   u2 = resid(m)^2; lm(u2 ~ <same regressors>);  LM = n * R2_aux ~ chisq(K)
#   HC0 standard error        sqrt(vcovHC(m, type = "HC0")["age", "age"])        (sandwich)
#   fixed effects, cluster SE feols(y ~ x | fcode, data = dat, cluster = ~fcode)   (fixest); within R2: r2(fe, "wr2")
#   AR(1)                     n = length(y); lm(y[-1] ~ y[-n])
#   half-life                 log(0.5) / log(rho);  delta-method SE: |dh/drho| * se(rho), dh/drho = -log(0.5)/(rho*log(rho)^2)
#   long-run mean             alpha / (1 - rho)
#   HAC SE                    sqrt(vcovHAC(m)["x", "x"])                          (sandwich, Newey-West defaults)
#   residual ACF band         +/- qnorm(0.975) / sqrt(n)
# Syntax to memorize (Part C: Q16-35)
#   data (ARCH)           library(quantmod); library(dplyr); prices = getSymbols("MSFT", from = as.Date("2023-01-03"), to = as.Date("2026-12-14"), auto.assign = FALSE)
#                         returns = 100*as.vector(dailyReturn(Ad(prices))); n = length(returns)
#                         dat = data.frame(date = as.Date(index(prices))[3:n], r = returns[3:n], lr = lag(returns)[3:n])
#   ARCH(1) neg. loglik   m = par[1]; om = exp(par[2]); alph = plogis(par[3]); lag_e = dat$lr - m
#                         sig2 = om + alph*lag_e^2; -sum(log(dnorm(dat$r, mean = m, sd = sqrt(sig2))))     (Lecture 18.21)
#   ARCH(1) MLE           optim(c(mean(dat$r), log(var(dat$r)), 0), llfun); mu = par[1]; omega = exp(par[2]); alpha = plogis(par[3])
#   unconditional var.    omega / (1 - alpha)
#   conditional sd        sqrt(omega + alpha*(dat$lr - mu)^2);  which.max(...) gives the day
#   next-day forecast     sqrt(omega + alpha*(r_T - mu)^2)               (Lecture 18.19)
#   density loglik        sum(0.5*log(2) - log(theta) - 0.5*log(pi) - x^2/(2*theta^2))     f(x|theta) = sqrt(2)/(theta*sqrt(pi)) exp(-x^2/(2 theta^2))
#   density derivative    -n/theta + sum(x^2)/theta^3                    (or numDeriv::grad(ll, theta))
#   density MLE           sqrt(mean(x^2))                                (or optimize(ll, c(0.01, 50), maximum = TRUE)$maximum)
#   exponential loglik    sum(dexp(X, rate = lambda, log = TRUE))  =  n*log(lambda) - lambda*sum(X)
#   exponential MLE       n / sum(X);   SE = lambda_hat / sqrt(n)   (from -H^-1, H = -n/lambda^2)
#   z test and p-value    z = (lambda_hat - lambda_0) / SE;   p = 2*pnorm(-abs(z))
#   data (mixture)        prices = getSymbols("XLF", ...); returns = 100*as.vector(dailyReturn(Ad(prices))); returns = returns[2:n]
#   component-1 loglik    sum(dnorm(returns, mean = -0.5, sd = 2, log = TRUE))
#   mixture loglik        sum(log(pi1*dnorm(r, mu1, s1) + (1 - pi1)*dnorm(r, mu2, s2)))
#   mixture MLE           optim over (qlogis^-1 pi1, mu2, log s2) from many starts; pi1 = plogis(), s2 = exp()
#   restricted (mu2=mu1)  optim over (qlogis^-1 pi1, log s2), mu2 fixed at -0.5
#   LR test               LR = 2*(LL_unrestricted - LL_restricted);  p = pchisq(LR, df = 1, lower.tail = FALSE)

suppressMessages({
  library(wooldridge)
  library(sandwich)
  library(fixest)
  library(fredr)
  library(dplyr)
  library(quantmod)
})
fredr_set_key("296957903c04db2287e557c017c3ad45")
options(digits = 7)

conclusion = function(p) {
  if (p > 0.10) "a" else if (p > 0.05) "b" else if (p > 0.01) "c" else if (p > 0.001) "d" else "e"
}

# ============================================================================
# PART A: UNIT 3 (Q1-15)
# ============================================================================

# ---- Q1-4: k401ksubs, heteroskedasticity ----
dat = wooldridge::k401ksubs
dat = subset(dat, age >= 35)
m = lm(nettfa ~ inc + age + male + e401k, data = dat)

# Q1. R-squared from the OLS regression
round(summary(m)$r.squared, 4)   # (d)

# Q2. R-squared of the Breusch-Pagan auxiliary regression (squared residuals on the regressors)
u2 = resid(m)^2
new_data = if (!is.null(m$na.action)) dat[-m$na.action, ] else dat
aux = lm(u2 ~ inc + age + male + e401k, data = cbind(new_data, u2 = u2))
round(summary(aux)$r.squared, 5)   # (c)

# Q3. BP test of homoskedasticity: LM = n * R2_aux, df = number of regressors
LM = nobs(aux) * summary(aux)$r.squared
p_bp = pchisq(LM, df = 4, lower.tail = FALSE)
c(LM = round(LM, 2), p = signif(p_bp, 3))   # (e)

# Q4. HC0 standard error for age (no degrees-of-freedom adjustment)
round(sqrt(vcovHC(m, type = "HC0")["age", "age"]), 5)   # (c)

# ---- Q5-7: jtrain, firm fixed effects with firm-clustered SE ----
dat = wooldridge::jtrain
fe = feols(log(scrap) ~ d88 + d89 + grant + grant_1 | fcode, data = dat, cluster = ~fcode)

# Q5. Within-R-squared
round(r2(fe, "wr2"), 4)   # (d)

# Q6. firm-clustered standard error for grant
ct = coeftable(fe)
round(ct["grant", "Std. Error"], 4)   # (a)

# Q7. H0: coefficient on grant = 0 (clustered). fixest uses a t distribution with G - 1 df.
c(t = round(ct["grant", "t value"], 2), p = signif(ct["grant", "Pr(>|t|)"], 3))   # (b)

# ---- Q8-11: PNFIC1, AR(1) ----
y = fredr("PNFIC1", observation_start = as.Date("2007-01-01"), observation_end = as.Date("2025-12-31"), units = "pca")$value
n = length(y)
ar = lm(y[-1] ~ y[-n])
rho = unname(coef(ar)["y[-n]"]); alpha = unname(coef(ar)["(Intercept)"])
se_rho = summary(ar)$coefficients["y[-n]", "Std. Error"]

# Q8. OLS estimate of rho
round(rho, 4)   # (a)
paste0("n = ", sum(!is.na(y)), " non-missing observations")

# Q9. Half-life: rho^h = 0.5
h = log(0.5) / log(rho)
round(h, 4)   # (e)

# Q10. H0: h = 1.45. h is a nonlinear function of rho, so use the delta method:
#   se(h) = |dh/drho| * se(rho),  dh/drho = -log(0.5) / (rho * log(rho)^2)
se_h = abs(-log(0.5) / (rho * log(rho)^2)) * se_rho
t_h = (h - 1.45) / se_h
p_h = 2 * pt(-abs(t_h), df = df.residual(ar))
c(t = round(t_h, 2), p = signif(p_h, 3))   # (b)
#   Alternative: test the equivalent H0: rho = 0.5^(1/1.45) directly with the t-statistic for rho.
rho0 = 0.5^(1 / 1.45)
t_direct = (rho - rho0) / se_rho
p_direct = 2 * pt(-abs(t_direct), df = df.residual(ar))
c(t = round(t_direct, 2), p = signif(p_direct, 3), conclusion = conclusion(p_direct))   # alternative direct test on rho

# Q11. Unconditional mean alpha / (1 - rho)
round(alpha / (1 - rho), 3)   # (d)

# ---- Q12-15: HOUSTMW on PERMITMW, time-series regression ----
starts_data = fredr("HOUSTMW",
  observation_start = as.Date("2005-01-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(starts = value)

permits_data = fredr("PERMITMW",
  observation_start = as.Date("2005-01-01"),
  observation_end = as.Date("2026-10-01"),
  frequency = "m",
  units = "pc1") %>%
  select(date, value) %>%
  rename(permits = value)

dat = inner_join(starts_data, permits_data, by = "date")
m = lm(starts ~ permits, data = dat)
b = unname(coef(m)["permits"])

# Q12. Change in the outcome for a 10-percentage-point increase in permits growth
round(10 * b, 3)   # (a)

# Q13. t-statistic for H0: beta = 1 with conventional OLS SE
t_conv = (b - 1) / summary(m)$coefficients["permits", "Std. Error"]
round(t_conv, 3)   # (b)

# Q14. Residual ACF: first positive lag inside +/- 1.96/sqrt(n)
ac = acf(resid(m), plot = FALSE, lag.max = 36)$acf[-1]
band = qnorm(0.975) / sqrt(nobs(m))
first = which(abs(ac) <= band)[1]
first   # (e)
paste0("band = +/- ", round(band, 4), ", lag-1 ACF = ", round(ac[1], 4))

# Q15. t-statistic for H0: beta = 1 with HAC SE (vcovHAC defaults: Newey-West, prewhitened)
t_hac = (b - 1) / sqrt(vcovHAC(m)["permits", "permits"])
round(t_hac, 3)   # (d)
(b - 1) / sqrt(NeweyWest(m, prewhite = FALSE)["permits", "permits"])   # HAC t without prewhitening

# ============================================================================
# PART C: UNIT 4 (Q16-35)
# ============================================================================

# ---- Q16-20: MSFT daily returns, ARCH(1) by MLE ----
prices = getSymbols("MSFT",
  from = as.Date("2023-01-03"),
  to = as.Date("2026-12-14"),
  auto.assign = FALSE)

returns = 100*as.vector(dailyReturn(Ad(prices)))
n = length(returns)
dat = data.frame(
  date = as.Date(index(prices))[3:n],
  r = returns[3:n],
  lr = dplyr::lag(returns)[3:n]   # dplyr::lag (stats::lag does NOT shift numeric vectors!)
)

# Q16. Average return in the constructed sample
round(mean(dat$r), 5)   # (c)

# ARCH(1) negative log-likelihood, lecture parameterization (omega > 0, 0 < alpha < 1)
llfun = function(par) {
  m = par[1]
  om = exp(par[2])
  alph = plogis(par[3])
  lag_e = dat$lr - m
  sig2 = om + alph * lag_e^2
  pr = dnorm(dat$r, mean = m, sd = sqrt(sig2))
  -sum(log(pr))
}
# Need to supply starting values
mle_res = optim(c(mean(dat$r), log(var(dat$r)), 0), llfun, control = list(maxit = 10000, reltol = 1e-14))
mle_res = optim(mle_res$par, llfun, method = "BFGS", control = list(maxit = 10000, reltol = 1e-15))   # polish
mle_mu = mle_res$par[1]
mle_omega = exp(mle_res$par[2])
mle_alpha = plogis(mle_res$par[3])
c(mu = mle_mu, omega = mle_omega, alpha = mle_alpha, convergence = mle_res$convergence)

# Q17. MLE of alpha
round(mle_alpha, 4)   # (d)

# Q18. Unconditional variance of a stationary ARCH(1): omega / (1 - alpha)
round(mle_omega / (1 - mle_alpha), 3)   # (a)

# Q19. Day with the highest predicted conditional volatility
cond_sd = sqrt(mle_omega + mle_alpha * (dat$lr - mle_mu)^2)
format(dat$date[which.max(cond_sd)], "%B %d, %Y")   # (e)

# Q20. Forecast of next day's conditional sd: sqrt(omega + alpha * e_T^2), e_T = r_T - mu
e_T = tail(dat$r, 1) - mle_mu
round(sqrt(mle_omega + mle_alpha * e_T^2), 3)   # (b)

# ---- Q21-24: density f(x|theta) = sqrt(2)/(theta*sqrt(pi)) * exp(-x^2/(2*theta^2)) ----
x = c(2.104, 4.512, 1.037, 5.286, 0.663, 3.418)
n_x = length(x)
ll = function(theta) sum(0.5*log(2) - log(theta) - 0.5*log(pi) - x^2/(2*theta^2))

# Q21. Log-likelihood at each listed theta; pick the largest
grid = c(2.41, 2.78, 3.12, 3.55, 3.97)
round(setNames(sapply(grid, ll), grid), 4)   # (c) theta = 3.12

# Q22. Log-likelihood at theta = 2.9
round(ll(2.9), 2)   # (b)

# Q23. Derivative of the log-likelihood at theta = 2.9: -n/theta + sum(x^2)/theta^3
round(-n_x/2.9 + sum(x^2)/2.9^3, 4)   # (a)
round(numDeriv::grad(ll, 2.9), 4)   # numerical check

# Q24. MLE of theta: sqrt(mean(x^2))
round(sqrt(mean(x^2)), 3)   # (e)
round(optimize(ll, c(0.01, 50), maximum = TRUE)$maximum, 3)   # numerical check

# ---- Q25-29: exponential, f(x|lambda) = lambda exp(-lambda x) ----
X = c(0.12, 0.45, 0.03, 1.1, 0.62, 0.27)
nobs = length(X)

# Q25. Log-likelihood at lambda = 0.75
round(sum(dexp(X, rate = 0.75, log = TRUE)), 4)   # (c)

# Q26. MLE of lambda: n / sum(X)
lambda_hat = nobs / sum(X)
round(lambda_hat, 4)   # (b)

# Q27. SE of lambda_hat: sqrt(-1/H), H = -n/lambda^2, so SE = lambda_hat / sqrt(n)
se = lambda_hat / sqrt(nobs)
round(se, 4)   # (d)
negll = function(l) -sum(dexp(X, rate = l, log = TRUE))
round(sqrt(1 / optim(1, negll, method = "BFGS", hessian = TRUE)$hessian[1, 1]), 4)   # numerical check from optim Hessian

# Q28. z-statistic for H0: lambda = 1.2
z = (lambda_hat - 1.2) / se
round(z, 4)   # (e)

# Q29. Two-sided p-value
round(2 * pnorm(-abs(z)), 4)   # (c)

# ---- Q30-35: XLF daily returns, two-component normal mixture (component 1 fixed: mu1 = -0.5, sigma1 = 2) ----
prices = getSymbols("XLF",
  from = as.Date("2021-12-22"),
  to = as.Date("2026-12-15"),
  auto.assign = FALSE)

returns = 100*as.vector(dailyReturn(Ad(prices)))
n = length(returns)
returns = returns[2:n]
mu1 = -0.5; sigma1 = 2

# Q30. Sample average daily return for XLF
round(mean(returns), 5)   # (a)

# Q31. Log-likelihood if every return comes from component 1
round(sum(dnorm(returns, mean = mu1, sd = sigma1, log = TRUE)), 0)   # (d)

# Mixture negative log-likelihoods. Parameters are transformed so that 0 < pi1 < 1 and sigma2 > 0:
#   unrestricted: p = (logit pi1, mu2, log sigma2);   restricted (mu2 = mu1): p = (logit pi1, log sigma2)
nll_u = function(p) {
  pi1 = plogis(p[1]); mu2 = p[2]; sigma2 = exp(p[3])
  -sum(log(pi1 * dnorm(returns, mu1, sigma1) + (1 - pi1) * dnorm(returns, mu2, sigma2)))
}
nll_r = function(p) {
  pi1 = plogis(p[1]); sigma2 = exp(p[2])
  -sum(log(pi1 * dnorm(returns, mu1, sigma1) + (1 - pi1) * dnorm(returns, mu1, sigma2)))
}
# The mixture likelihood can have flat spots and degenerate solutions (pi1 -> 0 or 1, sigma2 -> 0 or Inf),
# so try many starting values and keep the best non-degenerate fit.
best_u = NULL
for (pi0 in c(0.03, 0.1, 0.25, 0.5, 0.75, 0.9, 0.97)) for (m0 in c(-3, -1, 0, 0.5, 1.5, 3)) for (s0 in c(0.4, 1, 2, 3.5, 6)) {
  fit = try(optim(c(qlogis(pi0), m0, log(s0)), nll_u, method = "BFGS", control = list(maxit = 5000, reltol = 1e-13)), silent = TRUE)
  if (inherits(fit, "try-error") || !is.finite(fit$value)) next
  pi_fit = plogis(fit$par[1]); s_fit = exp(fit$par[3])
  if (pi_fit > 1e-3 && pi_fit < 1 - 1e-3 && s_fit > 0.01 && s_fit < 100 && (is.null(best_u) || fit$value < best_u$value)) best_u = fit
}
best_u = optim(best_u$par, nll_u, method = "BFGS", control = list(maxit = 5000, reltol = 1e-15))   # polish
pi1_hat = plogis(best_u$par[1]); mu2_hat = best_u$par[2]; sigma2_hat = exp(best_u$par[3])
LL_u = -best_u$value
c(pi1 = pi1_hat, mu2 = mu2_hat, sigma2 = sigma2_hat, LL_unrestricted = LL_u)
nlm_u = nlm(nll_u, best_u$par, iterlim = 1000)
c(nlm_pi1 = plogis(nlm_u$estimate[1]), nlm_LL = -nlm_u$minimum)   # check with nlm

# Q32. Estimated mixing probability of component 1
round(pi1_hat, 4)   # (a)

# Q33. Restricted model with mu2 = mu1 = -0.5: maximized log-likelihood
best_r = NULL
for (pi0 in c(0.02, 0.1, 0.3, 0.5, 0.7, 0.9, 0.98)) for (s0 in c(0.3, 0.7, 1.2, 2, 3, 5, 8)) {
  fit = try(optim(c(qlogis(pi0), log(s0)), nll_r, method = "BFGS", control = list(maxit = 5000, reltol = 1e-13)), silent = TRUE)
  if (inherits(fit, "try-error") || !is.finite(fit$value)) next
  pi_fit = plogis(fit$par[1]); s_fit = exp(fit$par[2])
  if (pi_fit > 1e-3 && pi_fit < 1 - 1e-3 && s_fit > 0.01 && s_fit < 100 && (is.null(best_r) || fit$value < best_r$value)) best_r = fit
}
best_r = optim(best_r$par, nll_r, method = "BFGS", control = list(maxit = 5000, reltol = 1e-15))   # polish
LL_r = -best_r$value
c(pi1_restricted = plogis(best_r$par[1]), sigma2_restricted = exp(best_r$par[2]), LL_restricted = LL_r)
round(LL_r, 0)   # (c)

# Q34. Likelihood ratio statistic for H0: mu2 = -0.5
LR = 2 * (LL_u - LL_r)
round(LR, 1)   # (e)

# Q35. Most stringent significance level: compare the LR p-value with 0.10, 0.05, 0.01 and 0.001
p_LR = pchisq(LR, df = 1, lower.tail = FALSE)
p_LR
c(reject_10pct = p_LR < 0.10, reject_5pct = p_LR < 0.05, reject_1pct = p_LR < 0.01, reject_0.1pct = p_LR < 0.001)   # (e) We can reject the null hypothesis at the 0.1% significance level.
