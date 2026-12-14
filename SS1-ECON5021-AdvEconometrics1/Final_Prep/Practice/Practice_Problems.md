# ECON 5021 Practice Problems (self-made): Unit 3 and Unit 4

> **Self-made practice.** These problems were written for this prep folder and are modeled on the
> lecture notes and on the exam format described in the Dec 10 announcement (computer-based
> multiple choice, plus time-series short answer). They are **not** instructor practice material.
> The instructor's own practice and Part B short answers could not be downloaded.
> Solutions are in [Practice_Solutions.md](Practice_Solutions.md).

Data: `Exercises/VT.rds` (VT returns), `Exercises/LSAT.rds` (item responses), and the
`intdef` data from the `wooldridge` package (annual US data with `i3` and `inf`).

---

## Part A. Unit 3 computer-based multiple choice (time series)

Use `library(wooldridge); d <- intdef; d <- d[order(d$year), ]` and create the lag
`d$inf_1 <- c(NA, head(d$inf, -1))`.

**A1.** How many observations are in `intdef`?

**A2.** Estimate the AR(1) $\text{inf}_t = \alpha + \rho\, \text{inf}_{t-1} + \varepsilon_t$. What is $\hat\rho$?

**A3.** Using $\hat\rho$ from A2, what is the half-life of an inflation shock (in years)?

**A4.** Using the A2 estimates, what is the long-run mean of inflation implied by the AR(1)?

**A5.** Estimate the FDL(1) $\text{i3}_t = \alpha + \delta_0 \text{inf}_t + \delta_1 \text{inf}_{t-1} + \varepsilon_t$. What is the impact propensity?

**A6.** For the A5 model, what is the long-run propensity?

**A7.** For the A5 model, what is the HAC standard error of $\hat\delta_1$ (`sandwich::vcovHAC`)?

**A8.** Is the conventional standard error of $\hat\delta_1$ larger or smaller than the HAC one? What does that imply for inference?

**A9.** What is the lag-1 autocorrelation of the residuals from the A2 AR(1)?

## Part B. Unit 3 short answer (time series)

**B1.** Define covariance stationarity and weak dependence. Why do they matter for OLS in time series?

**B2.** Explain why OLS estimation of an AR(1) is biased in finite samples but consistent when $|\rho|<1$.

**B3.** Starting from $y_t = \alpha + \rho y_{t-1} + \varepsilon_t$, show that a shock $s$ periods ago contributes $\rho^s\varepsilon_{t-s}$, and derive the half-life formula.

**B4.** Derive $\mu = \alpha/(1-\rho)$ and the mean-reversion form $y_t - \mu = \rho(y_{t-1}-\mu) + \varepsilon_t$.

**B5.** What is a spurious regression? Give an example and one remedy.

**B6.** Explain what HAC standard errors correct for, and write the Newey-West estimator of the middle matrix, including the weights.

**B7.** For an FDL(2), define the impact propensity, the cumulative effect after one period, and the long-run propensity.

**B8.** Explain the simultaneity problem in a structural VAR, how the reduced-form VAR avoids it, and the role of the Cholesky decomposition.

**B9.** Write the IRF of a VAR(1) at horizons $0, 1, h$, and explain how to build a counterfactual forecast.

**B10.** Why can variables that are constant within groups not be included in a fixed-effects regression? (Lecture 13)

## Part C. Unit 4 computer-based multiple choice (maximum likelihood)

**C1.** For an exponential distribution $f(x\mid\lambda) = \lambda e^{-\lambda x}$, write the log-likelihood for $n$ independent observations and give the closed-form MLE.

**C2.** Using `VT.rds`, take daily returns in percent, `y <- readRDS("VT.rds")$ror * 100`. Estimate a normal model by MLE with `optim`. Report $\hat\mu$, $\hat\sigma$ and the maximized log-likelihood.

**C3.** Fit a two-component normal mixture to the same data by MLE. Report $\hat\pi, \hat\mu_1, \hat\sigma_1, \hat\mu_2, \hat\sigma_2$ and the maximized log-likelihood. Use reparameterizations to keep $\pi \in (0,1)$ and $\sigma > 0$.

**C4.** Compute the LR statistic comparing the mixture with the normal model. Is the normal model nested in the mixture? What does that imply about using a $\chi^2$ critical value?

**C5.** Compute AIC and BIC for both models. Which model does each criterion choose?

**C6.** Get standard errors for the mixture parameters from the Hessian returned by `optim(..., hessian = TRUE)`. Explain the delta-method adjustment needed because of the reparameterization.

**C6b.** The lecture notes (slides 20.22-20.23) and the Dec 1 announcement use a **three-component** mixture for VT returns. Fit it by MLE, using the softmax parameterization for the three weights shown on slide 20.22. Report the weights, means, standard deviations and the maximized log-likelihood, and compute its BIC. Compare with the BIC of the two-component mixture and the normal.

**C7.** In the Rasch model, write the probability of a correct answer and the log-likelihood. If a student has ability $\theta = 1$ and an item has difficulty $b_j = 0$, what is the probability of a correct answer?

## Part D. Unit 4 conceptual

**D1.** Give two reasons to maximize the log-likelihood instead of the likelihood.

**D2.** Write the Newton-Raphson update and explain where it comes from.

**D3.** Describe the bisection algorithm.

**D4.** Write the general LR statistic, its distribution, and the condition for using it.

**D5.** How do you get standard errors for MLEs from `optim`? Write the z-statistic for $H_0: \theta_k = a_k$.

**D6.** Write AIC and BIC and explain when they are used instead of the LR test.

