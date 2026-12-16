# ECON 5021 Final Data Analysis: Original sample (26121000001) - solution key
# Covers practice_final_mcq_original.r and practice_final_frq_original.r (same questions).
# MCQ: 1c 2b 3e 4a 5c 6e 7c 8b 9b 10a 11d 12c 13e 14d 15a 16a 17b 18c 19b
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Key by the assistant, not the instructor: no official key exists for this sample.
# Needs internet access to FRED (questions 8-11). FRED revisions can move the last digit.

# Syntax to memorize
#   BP auxiliary regression   u2 = resid(m)^2; lm(u2 ~ <same regressors>);  LM = n * R2_aux ~ chisq(K)
#   HC0 standard error        sqrt(vcovHC(m, type = "HC0")["inc", "inc"])        (sandwich)
#   fixed effects, cluster SE feols(y ~ x | fcode, data = dat, cluster = ~fcode)   (fixest); within R2: r2(fe, "wr2")
#   AR(1)                     n = length(y); lm(y[-1] ~ y[-n])
#   half-life                 log(0.5) / log(rho);  delta-method SE: |dh/drho| * se(rho), dh/drho = -log(0.5)/(rho*log(rho)^2)
#   long-run mean             alpha / (1 - rho)
#   density loglik            sum(log(a*theta) + (a-1)*log(x) + (theta-1)*log(1 - x^a)),  a = 2.1   (theta and a are swapped relative to the Unit 4 sample)
#   density gradient          n/theta + sum(log(1 - x^a))   (or numDeriv::grad(ll, theta))
#   density MLE               -n / sum(log(1 - x^a));   optimize(ll, c(0.01, 50), maximum = TRUE)$maximum
#   exponential loglik        sum(dexp(X, rate = lambda, log = TRUE))  =  n*log(lambda) - lambda*sum(X)
#   exponential MLE           n / sum(X);   SE = lambda_hat / sqrt(n)   (from -H^-1, H = -n/lambda^2)
#   z test and p-value        z = (lambda_hat - lambda_0) / SE;   p = 2*pnorm(-abs(z))

library(wooldridge)
library(sandwich)
library(fixest)
library(fredr)
fredr_set_key("296957903c04db2287e557c017c3ad45")

conclusion = function(p) {
  if (p > 0.10) "a" else if (p > 0.05) "b" else if (p > 0.01) "c" else if (p > 0.001) "d" else "e"
}

# ---- Q1-4: k401ksubs, heteroskedasticity ----
dat = wooldridge::k401ksubs
m = lm(nettfa ~ inc + age + male + e401k, data = dat)

# Q1. R-squared from the OLS regression
round(summary(m)$r.squared, 4)   # (c)

# Q2. R-squared of the Breusch-Pagan auxiliary regression (squared residuals on the regressors)
u2 = resid(m)^2
new_data = if (!is.null(m$na.action)) dat[-m$na.action, ] else dat
aux = lm(u2 ~ inc + age + male + e401k, data = cbind(new_data, u2 = u2))
round(summary(aux)$r.squared, 5)   # (b)

# Q3. BP test of homoskedasticity: LM = n * R2_aux, df = number of regressors
LM = nobs(aux) * summary(aux)$r.squared
p_bp = pchisq(LM, df = 4, lower.tail = FALSE)
c(LM = round(LM, 2), p = signif(p_bp, 3), letter = conclusion(p_bp))   # (e)

# Q4. HC0 standard error for inc (beta_1; no degrees-of-freedom adjustment)
round(sqrt(vcovHC(m, type = "HC0")["inc", "inc"]), 5)   # (a)

# ---- Q5-7: jtrain, firm fixed effects with firm-clustered SE ----
dat = wooldridge::jtrain
fe = feols(log(scrap) ~ d88 + d89 + grant + grant_1 + log(sales) + log(employ) | fcode, data = dat, cluster = ~fcode)

# Q5. Within-R-squared
round(r2(fe, "wr2"), 4)   # (c)

# Q6. firm-clustered standard error for grant
ct = coeftable(fe)
round(ct["grant", "Std. Error"], 4)   # None of the above   # (e)

# Q7. H0: coefficient on grant = 0 (clustered). fixest uses a t distribution with G - 1 df.
p_g = ct["grant", "Pr(>|t|)"]
c(t = round(ct["grant", "t value"], 2), p = signif(p_g, 3), letter = conclusion(p_g))   # (c)

# ---- Q8-11: FPIC1, AR(1) ----
y = fredr("FPIC1", observation_start = as.Date("2007-01-01"), observation_end = as.Date("2025-12-31"), units = "pca")$value
n = length(y)
ar = lm(y[-1] ~ y[-n])
rho = unname(coef(ar)["y[-n]"]); alpha = unname(coef(ar)["(Intercept)"])
se_rho = summary(ar)$coefficients["y[-n]", "Std. Error"]

# Q8. OLS estimate of rho
round(rho, 4)   # (b)
paste0("n = ", sum(!is.na(y)), " non-missing observations")

# Q9. Half-life: rho^h = 0.5
h = log(0.5) / log(rho)
round(h, 4)   # (b)

# Q10. H0: h = 0.47. h is a nonlinear function of rho, so use the delta method:
#   se(h) = |dh/drho| * se(rho),  dh/drho = -log(0.5) / (rho * log(rho)^2)
se_h = abs(-log(0.5) / (rho * log(rho)^2)) * se_rho
t_h = (h - 0.47) / se_h
p_h = 2 * pt(-abs(t_h), df = df.residual(ar))
c(t = round(t_h, 2), p = signif(p_h, 3), letter = conclusion(p_h))   # (a)
#   Alternative: test the equivalent H0: rho = 0.5^(1/0.47) directly with the t-statistic for rho.
rho0 = 0.5^(1 / 0.47)
t_direct = (rho - rho0) / se_rho
p_direct = 2 * pt(-abs(t_direct), df = df.residual(ar))
c(t = round(t_direct, 2), p = signif(p_direct, 3), conclusion = conclusion(p_direct))   # alternative direct test on rho
#   The key uses the delta method, because the hypothesis is stated about h (same convention as Exam3 Q10).

# Q11. Unconditional mean alpha / (1 - rho)
round(alpha / (1 - rho), 3)   # (d)

# ---- Q12-14: density f(x|theta) = (a*theta) x^(a-1) (1 - x^a)^(theta-1), a = 2.1 ----
x = c(0.55, 0.35, 0.67, 0.68, 0.65)
a = 2.1
ll = function(theta) sum(log(a * theta) + (a - 1) * log(x) + (theta - 1) * log(1 - x^a))
nobs = length(x)

# Q12. Log-likelihood at each listed theta; pick the largest
grid = c(4.91, 0.357, 1.52, 3.93, 0.0624)
round(setNames(sapply(grid, ll), grid), 4)   # (c)

# Q13. Gradient of the log-likelihood at theta = 0.7
g = function(theta) nobs / theta + sum(log(1 - x^a))
round(g(0.7), 4)   # None of the above   # (e)
round(numDeriv::grad(ll, 0.7), 4)   # numerical check

# Q14. MLE of theta: -n / sum(log(1 - x^a))
round(-nobs / sum(log(1 - x^a)), 4)   # (d)
round(optimize(ll, c(0.01, 50), maximum = TRUE)$maximum, 4)   # numerical check

# ---- Q15-19: exponential, f(x|lambda) = lambda exp(-lambda x) ----
X = c(0.45, 0.09, 0.80, 1.19, 0.19, 0.07)
nobs = length(X)

# Q15. Log-likelihood at lambda = 0.86
round(sum(dexp(X, rate = 0.86, log = TRUE)), 4)   # (a)

# Q16. MLE of lambda: n / sum(X)
lambda_hat = nobs / sum(X)
round(lambda_hat, 4)   # (a)

# Q17. SE of lambda_hat: sqrt(-1/H), H = -n/lambda^2, so SE = lambda_hat / sqrt(n)
se = lambda_hat / sqrt(nobs)
round(se, 4)   # (b)
negll = function(l) -sum(dexp(X, rate = l, log = TRUE))
round(sqrt(1 / optim(1, negll, method = "BFGS", hessian = TRUE)$hessian[1, 1]), 4)   # numerical check from optim Hessian

# Q18. z-statistic for H0: lambda = 1.8
z = (lambda_hat - 1.8) / se
round(z, 4)   # (c)

# Q19. Two-sided p-value
round(2 * pnorm(-abs(z)), 4)   # (b)
