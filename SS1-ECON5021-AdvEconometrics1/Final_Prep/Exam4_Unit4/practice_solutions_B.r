# ECON 5021 Unit 4 Data Analysis: Practice B (self-made variant) - solution key
# Covers practice_exam4_mcq_B.r and practice_exam4_frq_B.r (same questions).
# MCQ: 1e 2b 3d 4c 5a 6c 7d 8e 9a 10e 11a 12c 13b 14e 15d 16b 17e 18c 19d 20e
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Key by the assistant, not the instructor: no official key was posted for the sample.
# Needs internet access to Yahoo Finance (questions 1-5 and 15-20). Adjusted prices can be revised, which can move the last digit.

# Syntax to memorize
#   data (ARCH)           library(quantmod); library(dplyr); prices = getSymbols("JPM", from = as.Date("2022-06-01"), to = as.Date("2026-12-14"), auto.assign = FALSE)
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
#   data (mixture)        prices = getSymbols("XLK", ...); returns = 100*as.vector(dailyReturn(Ad(prices))); returns = returns[2:n]
#   component-1 loglik    sum(dnorm(returns, mean = -0.8, sd = 3, log = TRUE))
#   mixture loglik        sum(log(pi1*dnorm(r, mu1, s1) + (1 - pi1)*dnorm(r, mu2, s2)))
#   mixture MLE           optim over (qlogis^-1 pi1, mu2, log s2) from many starts; pi1 = plogis(), s2 = exp()
#   restricted (mu2=mu1)  optim over (qlogis^-1 pi1, log s2), mu2 fixed at -0.8
#   LR test               LR = 2*(LL_unrestricted - LL_restricted);  p = pchisq(LR, df = 1, lower.tail = FALSE)

suppressMessages({library(quantmod); library(dplyr)})
options(digits = 7)

# ---- Q1-5: JPM daily returns, ARCH(1) by MLE ----
prices = getSymbols("JPM",
  from = as.Date("2022-06-01"),
  to = as.Date("2026-12-14"),
  auto.assign = FALSE)

returns = 100*as.vector(dailyReturn(Ad(prices)))
n = length(returns)
dat = data.frame(
  date = as.Date(index(prices))[3:n],
  r = returns[3:n],
  lr = lag(returns)[3:n]
)

# Q1. Average return in the constructed sample
round(mean(dat$r), 5)   # (e)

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

# Q2. MLE of alpha
round(mle_alpha, 4)   # (b)

# Q3. Unconditional variance of a stationary ARCH(1): omega / (1 - alpha)
round(mle_omega / (1 - mle_alpha), 3)   # (d)

# Q4. Day with the highest predicted conditional volatility
cond_sd = sqrt(mle_omega + mle_alpha * (dat$lr - mle_mu)^2)
format(dat$date[which.max(cond_sd)], "%B %d, %Y")   # (c)

# Q5. Forecast of next day's conditional sd: sqrt(omega + alpha * e_T^2), e_T = r_T - mu
e_T = tail(dat$r, 1) - mle_mu
round(sqrt(mle_omega + mle_alpha * e_T^2), 3)   # (a)

# ---- Q6-9: density f(x|theta) = sqrt(2)/(theta*sqrt(pi)) * exp(-x^2/(2*theta^2)) ----
x = c(1.256, 2.803, 6.114, 0.452, 3.947, 4.69, 2.215)
n_x = length(x)
ll = function(theta) sum(0.5*log(2) - log(theta) - 0.5*log(pi) - x^2/(2*theta^2))

# Q6. Log-likelihood at each listed theta; pick the largest
grid = c(2.62, 3.19, 3.44, 3.88, 4.51)
round(setNames(sapply(grid, ll), grid), 4)   # (c) theta = 3.44

# Q7. Log-likelihood at theta = 4.4
round(ll(4.4), 2)   # (d)

# Q8. Derivative of the log-likelihood at theta = 4.4: -n/theta + sum(x^2)/theta^3
round(-n_x/4.4 + sum(x^2)/4.4^3, 4)   # (e)
round(numDeriv::grad(ll, 4.4), 4)   # numerical check

# Q9. MLE of theta: sqrt(mean(x^2))
round(sqrt(mean(x^2)), 3)   # (a)
round(optimize(ll, c(0.01, 50), maximum = TRUE)$maximum, 3)   # numerical check

# ---- Q10-14: exponential, f(x|lambda) = lambda exp(-lambda x) ----
X = c(0.2, 0.05, 0.88, 1.37)
nobs = length(X)

# Q10. Log-likelihood at lambda = 1.1
round(sum(dexp(X, rate = 1.1, log = TRUE)), 4)   # (e)

# Q11. MLE of lambda: n / sum(X)
lambda_hat = nobs / sum(X)
round(lambda_hat, 4)   # (a)

# Q12. SE of lambda_hat: sqrt(-1/H), H = -n/lambda^2, so SE = lambda_hat / sqrt(n)
se = lambda_hat / sqrt(nobs)
round(se, 4)   # (c)
negll = function(l) -sum(dexp(X, rate = l, log = TRUE))
round(sqrt(1 / optim(1, negll, method = "BFGS", hessian = TRUE)$hessian[1, 1]), 4)   # numerical check from optim Hessian

# Q13. z-statistic for H0: lambda = 0.9
z = (lambda_hat - 0.9) / se
round(z, 4)   # (b)

# Q14. Two-sided p-value
round(2 * pnorm(-abs(z)), 4)   # (e)

# ---- Q15-20: XLK daily returns, two-component normal mixture (component 1 fixed: mu1 = -0.8, sigma1 = 3) ----
prices = getSymbols("XLK",
  from = as.Date("2020-01-02"),
  to = as.Date("2026-12-15"),
  auto.assign = FALSE)

returns = 100*as.vector(dailyReturn(Ad(prices)))
n = length(returns)
returns = returns[2:n]
mu1 = -0.8; sigma1 = 3

# Q15. Sample average daily return for XLK
round(mean(returns), 5)   # (d)

# Q16. Log-likelihood if every return comes from component 1
round(sum(dnorm(returns, mean = mu1, sd = sigma1, log = TRUE)), 0)   # (b)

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

# Q17. Estimated mixing probability of component 1
round(pi1_hat, 4)   # (e)

# Q18. Restricted model with mu2 = mu1 = -0.8: maximized log-likelihood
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

# Q19. Likelihood ratio statistic for H0: mu2 = -0.8
LR = 2 * (LL_u - LL_r)
round(LR, 1)   # (d)

# Q20. Most stringent significance level: compare the LR p-value with 0.10, 0.05, 0.01 and 0.001
p_LR = pchisq(LR, df = 1, lower.tail = FALSE)
p_LR
c(reject_10pct = p_LR < 0.10, reject_5pct = p_LR < 0.05, reject_1pct = p_LR < 0.01, reject_0.1pct = p_LR < 0.001)   # (e) We can reject the null hypothesis at the 0.1% significance level.
