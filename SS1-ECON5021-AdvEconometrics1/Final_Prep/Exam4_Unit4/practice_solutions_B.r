# ECON 5021 Unit 4 Data Analysis: Practice B (self-made variant) - solution key
# Covers practice_exam4_mcq_B.r and practice_exam4_frq_B.r (same questions).
# MCQ: 1a 2d 3b 4d 5a 6b 7d 8c 9c 10a 11d 12b 13a
# The number printed is the answer; the letter in the comment is the MCQ choice.
# Key by the assistant, not the instructor: no official key was posted for the sample.
# Needs internet access to Yahoo Finance (questions 1-5). Adjusted prices can be revised, which can move the last digit.

# Syntax to memorize
#   data                  library(quantmod); prices = getSymbols("JPM", from = as.Date("2022-06-01"), to = as.Date("2026-12-14"), auto.assign = FALSE)
#                         returns = 100*as.vector(dailyReturn(Ad(prices))); n = length(returns)
#                         dat = data.frame(date = as.Date(index(prices))[3:n], r = returns[3:n], lr = lag(returns)[3:n])
#   ARCH(1) neg. loglik   m = par[1]; om = exp(par[2]); alph = plogis(par[3]); lag_e = dat$lr - m
#                         sig2 = om + alph*lag_e^2; -sum(log(dnorm(dat$r, mean = m, sd = sqrt(sig2))))     (Lecture 18.21)
#   ARCH(1) MLE           optim(c(mean(dat$r), log(var(dat$r)), 0), llfun); mu = par[1]; omega = exp(par[2]); alpha = plogis(par[3])
#   unconditional var.    omega / (1 - alpha)
#   conditional sd        sqrt(omega + alpha*(dat$lr - mu)^2);  which.max(...) gives the day
#   next-day forecast     sqrt(omega + alpha*(r_T - mu)^2)               (Lecture 18.19)
#   density loglik        sum(log(theta*b) + (theta-1)*log(x) + (b-1)*log(1 - x^theta)),  b = 5.0
#   density gradient      sum(1/theta + log(x) - (b-1)*x^theta*log(x)/(1 - x^theta))   (or numDeriv::grad(ll, theta))
#   density MLE           optimize(ll, c(0.01, 20), maximum = TRUE)$maximum
#   exponential loglik    sum(dexp(X, rate = lambda, log = TRUE))  =  n*log(lambda) - lambda*sum(X)
#   exponential MLE       n / sum(X);   SE = lambda_hat / sqrt(n)   (from -H^-1, H = -n/lambda^2)
#   z test and p-value    z = (lambda_hat - lambda_0) / SE;   p = 2*pnorm(-abs(z))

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
round(mean(dat$r), 4)   # (a)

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
mle_mu = mle_res$par[1]
mle_omega = exp(mle_res$par[2])
mle_alpha = plogis(mle_res$par[3])
c(mu = mle_mu, omega = mle_omega, alpha = mle_alpha, convergence = mle_res$convergence)

# Q2. MLE of alpha
round(mle_alpha, 4)   # (d)

# Q3. Unconditional variance of a stationary ARCH(1): omega / (1 - alpha)
round(mle_omega / (1 - mle_alpha), 3)   # (b)

# Q4. Day with the highest predicted conditional volatility
cond_sd = sqrt(mle_omega + mle_alpha * (dat$lr - mle_mu)^2)
format(dat$date[which.max(cond_sd)], "%B %d, %Y")   # (d)

# Q5. Forecast of next day's conditional sd: sqrt(omega + alpha * e_T^2), e_T = r_T - mu
e_T = tail(dat$r, 1) - mle_mu
round(sqrt(mle_omega + mle_alpha * e_T^2), 3)   # (a)

# ---- Q6-8: density f(x|theta) = (theta*b) x^(theta-1) (1 - x^theta)^(b-1), b = 5.0 ----
x = c(0.18, 0.42, 0.09, 0.33, 0.27)
b = 5.0
ll = function(theta) sum(log(theta * b) + (theta - 1) * log(x) + (b - 1) * log(1 - x^theta))

# Q6. Log-likelihood at each listed theta; pick the largest
grid = c(1.2, 1.6, 2, 2.4, 0.9)
round(setNames(sapply(grid, ll), grid), 4)   # (b) theta = 1.6

# Q7. Gradient of the log-likelihood at theta = 1.1
g = function(theta) sum(1/theta + log(x) - (b - 1) * x^theta * log(x) / (1 - x^theta))
round(g(1.1), 4)   # (d)
round(numDeriv::grad(ll, 1.1), 4)   # numerical check

# Q8. MLE of theta
round(optimize(ll, c(0.01, 20), maximum = TRUE)$maximum, 4)   # (c)

# ---- Q9-13: exponential, f(x|lambda) = lambda exp(-lambda x) ----
X = c(1.2, 0.35, 0.62, 0.18, 0.95)
nobs = length(X)

# Q9. Log-likelihood at lambda = 1.6
round(sum(dexp(X, rate = 1.6, log = TRUE)), 4)   # (c)

# Q10. MLE of lambda: n / sum(X)
lambda_hat = nobs / sum(X)
round(lambda_hat, 4)   # (a)

# Q11. SE of lambda_hat: sqrt(-1/H), H = -n/lambda^2, so SE = lambda_hat / sqrt(n)
se = lambda_hat / sqrt(nobs)
round(se, 4)   # (d)
negll = function(l) -sum(dexp(X, rate = l, log = TRUE))
round(sqrt(1 / optim(1, negll, method = "BFGS", hessian = TRUE)$hessian[1, 1]), 4)   # numerical check from optim Hessian

# Q12. z-statistic for H0: lambda = 1.1
z = (lambda_hat - 1.1) / se
round(z, 4)   # (b)

# Q13. Two-sided p-value
round(2 * pnorm(-abs(z)), 4)   # (a)
