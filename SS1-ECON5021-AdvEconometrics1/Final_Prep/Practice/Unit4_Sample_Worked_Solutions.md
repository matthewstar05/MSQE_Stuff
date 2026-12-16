# ECON 5021: Worked solutions to "Unit 4 Data Analysis Sample v1"

Source: `Exercises/Unit 4 Data Analysis Sample v1.pdf` ("ECON 5021 Unit 4 Data Analysis SAMPLE",
exam ID 26121400001, updated version compiled Dec 15, 2026 at 12:26 PM PT, 8 pages, 20 questions),
which replaces the earlier Dec 14 version (13 questions).
The Dec 10 announcement says Part C is "Computer based 20-25 multiple choice maximum likelihood (75 minutes)".

> **The solutions below are mine, not the instructor's.** No official answer key was posted on Canvas.
> They were computed in R on this Mac (R 4.6.1, quantmod, dplyr, numDeriv). Yahoo Finance
> adjusted prices can be revised retroactively, which can move the last digit. Where a computed value
> differs slightly in the last rounded digit (Q3), I explain why.

| Q | Answer | Computed value |
| --- | --- | --- |
| 1 | d. 0.08130 percent | `mean(dat$r) = 0.08130` |
| 2 | e. 0.2748 | $\hat\alpha = 0.2748$ |
| 3 | b. 2.990 | $\hat\omega/(1-\hat\alpha) = 2.9894$ (see note below) |
| 4 | e. April 10, 2025 | $\max \hat\sigma_t$ on `2025-04-10` |
| 5 | c. 1.549 | $\sqrt{\hat\omega + \hat\alpha(r_T - \hat\mu)^2} = 1.549$ |
| 6 | e. 3.36 | grid LL $= (-19.99, -15.66, -14.58, -13.58, -12.59)$ |
| 7 | c. -12.50 | $LL(3.6) = -12.50$ |
| 8 | b. 0.2532 | $LL'(3.6) = 0.2532$ |
| 9 | d. 3.864 | $\hat\theta = \sqrt{\overline{x^2}} = 3.864$ |
| 10 | d. -2.6920 | $LL(0.89) = -2.6920$ |
| 11 | d. 2.1097 | $\hat\lambda = 5/2.37 = 2.1097$ |
| 12 | b. 0.9435 | $SE(\hat\lambda) = \hat\lambda/\sqrt{5} = 0.9435$ |
| 13 | e. None of the Above | $z = (2.1097 - 1.5)/0.9435 = 0.6462$ |
| 14 | e. None of the Above | two-sided $p = 0.5181$ |
| 15 | d. 0.08647 percent | `mean(returns) = 0.08647` |
| 16 | e. -2698 | $LL(\text{comp }1) = -2697.64$ |
| 17 | c. 0.1204 | unrestricted MLE $\hat\pi_1 = 0.1204$ ($\hat\mu_2 = 0.186, \hat\sigma_2 = 1.315, LL_{ur} = -2316.58$) |
| 18 | e. -2476 | restricted MLE ($\mu_2 = -0.677$): $LL_r = -2476.17$ |
| 19 | b. 319.2 | $LR = 2(-2316.58 + 2476.17) = 319.2 \sim \chi^2_1$ |
| 20 | e. reject at 0.1% | $p \approx 2.2\times 10^{-71}$ |

---

## Questions 1-5: AAPL daily returns, ARCH(1) by MLE

~~~r
library(quantmod)
library(dplyr)   # IMPORTANT: dplyr::lag shifts a numeric vector; stats::lag does NOT

prices = getSymbols("AAPL",
  from = as.Date("2024-07-07"),
  to = as.Date("2026-12-14"),
  auto.assign = FALSE)

returns = 100 * as.vector(dailyReturn(Ad(prices)))
n = length(returns)
dat = data.frame(
  date = as.Date(index(prices))[3:n],
  r = returns[3:n],
  lr = lag(returns)[3:n]
)

mean(dat$r)   # Q1

llfun = function(par) {
  m = par[1]
  om = exp(par[2])
  alph = plogis(par[3])   # exp(par[3]) / (1 + exp(par[3]))
  lag_e = dat$lr - m
  sig2 = om + alph * lag_e^2
  pr = dnorm(dat$r, mean = m, sd = sqrt(sig2))
  -sum(log(pr))
}

mle_res = optim(c(mean(dat$r), log(var(dat$r)), 0), llfun,
                control = list(maxit = 10000, reltol = 1e-14))
mle_res = optim(mle_res$par, llfun, method = "BFGS",
                control = list(maxit = 10000, reltol = 1e-15))

mle_mu    = mle_res$par[1]
mle_omega = exp(mle_res$par[2])
mle_alpha = plogis(mle_res$par[3])

mle_alpha                                        # Q2
mle_omega / (1 - mle_alpha)                      # Q3
cond_sd = sqrt(mle_omega + mle_alpha * (dat$lr - mle_mu)^2)
dat$date[which.max(cond_sd)]                     # Q4
e_T = tail(dat$r, 1) - mle_mu
sqrt(mle_omega + mle_alpha * e_T^2)              # Q5
~~~

1. `mean(dat$r) = 0.08130` percent: **d**. (Make sure `library(dplyr)` is loaded so `lag(returns)` is `dplyr::lag`; `stats::lag` leaves a numeric vector unshifted and corrupts the entire block.)
2. $\hat\alpha = 0.2748$: **e**. (Parameterizing $\omega = e^{\text{par}[2]}$ and $\alpha = \operatorname{plogis}(\text{par}[3])$ matches Lecture `18.21` and enforces $\omega > 0$ and $0 < \alpha < 1$.)
3. Unconditional variance $\hat\omega/(1-\hat\alpha) = 2.9894$ with tight tolerances and BFGS polish, whereas default Nelder-Mead on the untransformed parameters gives `2.9901`. The printed choice is `2.990` (nearest other choice is `3.249`), so **b**.
4. `dat$date[which.max(cond_sd)]` is `2025-04-10` (April 10, 2025): **e**. (Because $\sigma_t^2 = \omega + \alpha \varepsilon_{t-1}^2$, the day *after* the huge April 9, 2025 return has the largest conditional volatility.)
5. Next-day conditional standard deviation forecast uses $e_T = r_T - \hat\mu$ (not $\hat\varepsilon_{T-1}$): $\sqrt{\hat\omega + \hat\alpha e_T^2} = 1.549$: **c**.

---

## Questions 6-9: Half-normal density

$$f(x \mid \theta) = \frac{\sqrt{2}}{\theta\sqrt{\pi}}\exp\left(-\frac{x^2}{2\theta^2}\right)$$

For $n = 6$ i.i.d. observations $x = (3.772,\, 0.790,\, 0.861,\, 3.351,\, 3.930,\, 6.878)$,
$$LL(\theta) = \sum_{i=1}^n \left[\tfrac{1}{2}\ln 2 - \ln\theta - \tfrac{1}{2}\ln\pi - \frac{x_i^2}{2\theta^2}\right], \qquad LL'(\theta) = -\frac{n}{\theta} + \frac{\sum_{i=1}^n x_i^2}{\theta^3}, \qquad \hat\theta = \sqrt{\frac{1}{n}\sum_{i=1}^n x_i^2}.$$

~~~r
x = c(3.772, 0.790, 0.861, 3.351, 3.930, 6.878)
ll = function(theta) sum(0.5*log(2) - log(theta) - 0.5*log(pi) - x^2/(2*theta^2))

grid = c(1.703, 2.147, 2.353, 2.649, 3.36)
sapply(grid, ll)                            # Q6
ll(3.6)                                     # Q7
-length(x)/3.6 + sum(x^2)/3.6^3             # Q8 (check: numDeriv::grad(ll, 3.6))
sqrt(mean(x^2))                             # Q9 (check: optimize(ll, c(0.01, 50), maximum=TRUE)$maximum)
~~~

6. Evaluating $LL(\theta)$ on `(1.703, 2.147, 2.353, 2.649, 3.36)` gives `(-19.99, -15.66, -14.58, -13.58, -12.59)`. Largest is at $\theta = 3.36$: **e**.
7. $LL(3.6) = -12.50$: **c**.
8. $LL'(3.6) = -6/3.6 + 89.58975/3.6^3 = 0.2532$: **b**.
9. $\hat\theta = \sqrt{\overline{x^2}} = 3.864$: **d**.

---

## Questions 10-14: Exponential MLE

$X = (0.08,\, 0.00,\, 0.02,\, 0.73,\, 1.54)$ with $n = 5$, $f(x_i\mid\lambda) = \lambda e^{-\lambda x_i}$.

~~~r
X = c(0.08, 0.00, 0.02, 0.73, 1.54)
n = length(X)

sum(dexp(X, rate = 0.89, log = TRUE))       # Q10
lam_hat = n / sum(X)                        # Q11
se = lam_hat / sqrt(n)                      # Q12 (from -H^-1 = lam^2 / n)
z = (lam_hat - 1.5) / se                    # Q13
2 * pnorm(-abs(z))                          # Q14
~~~

10. $LL(0.89) = 5\ln(0.89) - 0.89(2.37) = -2.6920$: **d**.
11. $\hat\lambda = 5 / 2.37 = 2.1097$: **d**.
12. Since $LL''(\lambda) = -n/\lambda^2$, $\widehat{\operatorname{Var}}(\hat\lambda) = -H(\hat\lambda)^{-1} = \hat\lambda^2/n$, so $SE(\hat\lambda) = \hat\lambda/\sqrt{5} = 0.9435$: **b**. (In R with `optim(..., function(l) -sum(dexp(X, l, log=TRUE)), method="BFGS", hessian=TRUE)`, `optim` minimizes $-LL$, so its `$hessian` is already $-H$ and $\widehat{\operatorname{Var}} = \text{solve(res\$hessian)}$ directly.)
13. $z = (2.109705 - 1.5) / 0.943489 = 0.6462$. Not listed among `0.7501, 0.7163, 0.8637, 0.5608`: **e. None of the Above**.
14. Two-sided $p$-value $= 2\Phi(-0.6462) = 0.5181$. Not listed: **e. None of the Above**.

---

## Questions 15-20: XLE two-component normal mixture and LR test

Model: $r_t \sim \pi_1 N(-0.677, 2.85^2) + (1 - \pi_1) N(\mu_2, \sigma_2^2)$.

~~~r
library(quantmod)
prices = getSymbols("XLE",
  from = as.Date("2021-12-22"),
  to = as.Date("2026-12-15"),
  auto.assign = FALSE)

returns = 100 * as.vector(dailyReturn(Ad(prices)))
n = length(returns)
returns = returns[2:n]
mu1 = -0.677; sigma1 = 2.85

mean(returns)                                                # Q15
sum(dnorm(returns, mean = mu1, sd = sigma1, log = TRUE))     # Q16

nll_u = function(p) {
  pi1 = plogis(p[1]); mu2 = p[2]; sigma2 = exp(p[3])
  -sum(log(pi1*dnorm(returns, mu1, sigma1) + (1 - pi1)*dnorm(returns, mu2, sigma2)))
}
nll_r = function(p) {
  pi1 = plogis(p[1]); sigma2 = exp(p[2])
  -sum(log(pi1*dnorm(returns, mu1, sigma1) + (1 - pi1)*dnorm(returns, mu1, sigma2)))
}

# Multi-start BFGS avoids flat regions and boundary degeneracy (pi1 -> 1 or sigma2 -> 0)
best_u = NULL
for (pi0 in c(0.03, 0.1, 0.25, 0.5, 0.75, 0.9, 0.97))
  for (m0 in c(-3, -1, 0, 0.5, 1.5, 3))
    for (s0 in c(0.4, 1, 2, 3.5, 6)) {
      fit = try(optim(c(qlogis(pi0), m0, log(s0)), nll_u, method = "BFGS",
                      control = list(maxit = 5000, reltol = 1e-13)), silent = TRUE)
      if (inherits(fit, "try-error") || !is.finite(fit$value)) next
      pi_fit = plogis(fit$par[1]); s_fit = exp(fit$par[3])
      if (pi_fit > 1e-3 && pi_fit < 1 - 1e-3 && s_fit > 0.01 && s_fit < 100 &&
          (is.null(best_u) || fit$value < best_u$value)) best_u = fit
    }
best_u = optim(best_u$par, nll_u, method = "BFGS", control = list(maxit = 5000, reltol = 1e-15))
plogis(best_u$par[1])                                        # Q17
LL_u = -best_u$value

best_r = NULL
for (pi0 in c(0.02, 0.1, 0.3, 0.5, 0.7, 0.9, 0.98))
  for (s0 in c(0.3, 0.7, 1.2, 2, 3, 5, 8)) {
    fit = try(optim(c(qlogis(pi0), log(s0)), nll_r, method = "BFGS",
                    control = list(maxit = 5000, reltol = 1e-13)), silent = TRUE)
    if (inherits(fit, "try-error") || !is.finite(fit$value)) next
    pi_fit = plogis(fit$par[1]); s_fit = exp(fit$par[2])
    if (pi_fit > 1e-3 && pi_fit < 1 - 1e-3 && s_fit > 0.01 && s_fit < 100 &&
        (is.null(best_r) || fit$value < best_r$value)) best_r = fit
  }
best_r = optim(best_r$par, nll_r, method = "BFGS", control = list(maxit = 5000, reltol = 1e-15))
LL_r = -best_r$value                                         # Q18

LR = 2 * (LL_u - LL_r)                                       # Q19
pchisq(LR, df = 1, lower.tail = FALSE)                       # Q20
~~~

15. `mean(returns) = 0.08647` percent: **d**.
16. Single-component log-likelihood `sum(dnorm(returns, -0.677, 2.85, log=TRUE)) = -2697.64`, printed as `-2698`: **e**.
17. Unrestricted MLE gives $\hat\pi_1 = 0.1204$ ($\hat\mu_2 = 0.186, \hat\sigma_2 = 1.315, LL_{ur} = -2316.58$): **c**.
18. Restricted MLE with $\mu_2 = -0.677$ gives $LL_r = -2476.17$, printed as `-2476`: **e**. (Some single starting values converge to the degenerate boundary $\pi_1 \to 1$, returning `-2697.64`, which is why multi-start optimization + checking $0 < \hat\pi_1 < 1$ is critical.)
19. $LR = 2(-2316.58 - (-2476.17)) = 319.2$: **b**.
20. $p = P(\chi^2_1 \ge 319.2) \approx 2.2\times 10^{-71} < 0.001$: reject $H_0$ at the 0.1% significance level (**e**).

---

## What this sample shows about Part C

- The updated sample matches the announced Part C format (20-25 computer-based MLE MCQ in 75 minutes) across four blocks: ARCH(1) with `optim` reparameterization, custom-density log-likelihood/derivative/MLE, exponential closed-form/Hessian inference, and a constrained two-component normal mixture with an LR test.
- Two main traps to watch on exam day:
  1. **Always load `library(dplyr)`** before `lag(returns)` in the ARCH data setup (`stats::lag` does not shift numeric vectors).
  2. **Check mixture starting values** (`pi1` via `plogis`, `sigma2` via `exp`) because single starting points can get trapped at $\pi_1 \to 1$ (returning the component-1 log-likelihood instead of the true mixture optimum).
