# ECON 5021 Practice Solutions (self-made practice)

> Solutions to [Practice_Problems.md](Practice_Problems.md). The numerical answers were computed in
> R on this Mac. Your results can differ slightly with different optimizer settings or starting values.

## Part A

Setup:
~~~r
library(wooldridge); library(sandwich)
d <- intdef; d <- d[order(d$year), ]
d$inf_1 <- c(NA, head(d$inf, -1))
~~~

- **A1.** $n = 56$.
- **A2.** `a <- lm(inf ~ inf_1, data = d)`: $\hat\alpha = 1.1717$, $\hat\rho = 0.6736$.
- **A3.** $h = \ln 0.5 / \ln 0.6736 \approx 1.75$ years.
- **A4.** $\mu = \hat\alpha/(1-\hat\rho) = 1.1717/(1-0.6736) \approx 3.59$.
- **A5.** `m <- lm(i3 ~ inf + inf_1, data = d)`: $\hat\delta_0 = 0.5182$ (impact propensity). Also $\hat\delta_1 = 0.2589$.
- **A6.** $LRP = 0.5182 + 0.2589 = 0.7770$.
- **A7.** `sqrt(diag(vcovHAC(m)))`: HAC SE of $\hat\delta_1 \approx 0.1553$.
- **A8.** The conventional SE is $0.1135$, which is **smaller** than the HAC SE $0.1553$. Conventional inference would overstate precision.
- **A9.** `acf(residuals(a), plot=FALSE)$acf[2]` $\approx 0.161$.

## Part B

**B1.** Covariance stationarity: constant mean, constant variance, and autocovariances that depend only on the lag. Weak dependence: $\operatorname{Cov}(x_t, x_{t+h})\to 0$ as $h\to\infty$. Together they allow time-series versions of the LLN and CLT, which give OLS consistency and asymptotic normality.

**B2.** In $y_t = \rho y_{t-1} + \varepsilon_t$, the regressor $y_{t-1}$ depends on $\varepsilon_{t-1}$, so strict exogeneity fails and OLS is biased in finite samples. If $|\rho|<1$, the process is stationary and weakly dependent, so a LLN applies and OLS is consistent because $y_{t-1}$ is uncorrelated with the current $\varepsilon_t$.

**B3.** Substitute: $y_t = \alpha + \rho(\alpha + \rho y_{t-2} + \varepsilon_{t-1}) + \varepsilon_t = \alpha(1+\rho) + \rho^2 y_{t-2} + \rho\varepsilon_{t-1} + \varepsilon_t$. Repeating gives the contribution $\rho^s\varepsilon_{t-s}$. The half-life solves $\rho^h = 0.5$, so $h = \ln 0.5/\ln\rho$.

**B4.** With $|\rho|<1$, $E(y_t) = E(y_{t-1}) = \mu$, so $\mu = \alpha + \rho\mu$ and $\mu = \alpha/(1-\rho)$. Subtract $\mu = \alpha + \rho\mu$ from the AR(1) to get $y_t - \mu = \rho(y_{t-1}-\mu) + \varepsilon_t$.

**B5.** Regressing two unrelated nonstationary series can produce a high $R^2$ and significant coefficients. Example: `y = cumsum(rnorm(1000)); x = cumsum(rnorm(1000)); lm(y ~ x)`. Remedy: transform to stationarity, for example with first differences or log differences.

**B6.** HAC corrects standard errors for heteroskedasticity and serial correlation, without changing the coefficients. With $g_t = x_t\hat\varepsilon_t$:
$$\hat\Sigma = \sum_{t=1}^T g_tg_t' + \sum_{s=1}^L w_s\sum_{t=s+1}^T (g_tg_{t-s}' + g_{t-s}g_t'), \qquad w_s = 1 - \frac{s}{L+1}$$

**B7.** For $y_t = \alpha + \delta_0 x_t + \delta_1 x_{t-1} + \delta_2 x_{t-2} + \varepsilon_t$: impact propensity $=\delta_0$; cumulative effect after one period $D_1 = \delta_0+\delta_1$; long-run propensity $= \delta_0+\delta_1+\delta_2$.

**B8.** In a structural VAR, each equation includes contemporaneous values of the other variables. A shock to one variable moves the others at the same time, so those regressors are endogenous and OLS is inconsistent. The reduced form puts only lagged values on the right-hand side and can be estimated by OLS. Its errors are combinations of structural shocks. The Cholesky decomposition $\Sigma = PP'$ writes $e_t = P\eta_t$ with uncorrelated shocks. The ordering imposes contemporaneous restrictions that identify the shocks.

**B9.** $IRF(0) = P\eta$, $IRF(1) = A_1P\eta$, $IRF(h) = A_1^h P\eta$. Counterfactual: baseline forecast plus the IRF, $\hat z_{T+h}^{\text{shock}} = \hat z_{T+h}^{\text{baseline}} + IRF(h)$.

**B10.** Fixed effects are identified from within-group variation. A variable constant within groups has $x_{it} - \bar x_i = 0$ after demeaning, so it is perfectly collinear with the fixed effects.

## Part C

**C1.** $LL(\lambda) = n\ln\lambda - \lambda\sum_i x_i$. FOC: $n/\lambda - \sum x_i = 0$, so $\hat\lambda = 1/\bar x$.

**C2.** Normal MLE: $\hat\mu \approx 0.0409$, $\hat\sigma \approx 1.2892$, $LL \approx -7752.49$.
~~~r
v <- readRDS("VT.rds"); y <- v$ror * 100
o <- optim(c(mean(y), log(sd(y))), function(p) -sum(dnorm(y, p[1], exp(p[2]), log = TRUE)))
~~~

**C3.** Two-component mixture (best of 20 random starts):
$\hat\pi \approx 0.847$, $\hat\mu_1 \approx 0.095$, $\hat\sigma_1 \approx 0.763$, $\hat\mu_2 \approx -0.261$, $\hat\sigma_2 \approx 2.743$, $LL \approx -6943.80$.
~~~r
nll <- function(p) {
  pi_ <- 1/(1+exp(-p[1])); s1 <- exp(p[3]); s2 <- exp(p[5])
  -sum(log(pi_*dnorm(y, p[2], s1) + (1-pi_)*dnorm(y, p[4], s2)))
}
~~~
Component labels can swap between runs.

**C4.** $LR = 2(-6943.80 + 7752.49) \approx 1617.4$. The normal is nested in the mixture only in a nonstandard way: the restriction $\pi = 0$ or $\pi = 1$ is on the boundary, and the other component's parameters are not identified under it. So the usual $\chi^2$ reference distribution does not apply cleanly. AIC/BIC are the comparison the notes use for non-nested or irregular cases.

**C5.** Mixture: AIC $\approx 13897.6$, BIC $\approx 13929.8$. Normal: AIC $\approx 15509.0$, BIC $\approx 15521.9$. Both criteria choose the **mixture**. (The lecture slide reports a BIC difference of about 1592, which matches $15521.9 - 13929.8$.)

**C6.** `V <- solve(o$hessian)` is the covariance of the **transformed** parameters $({\rm logit}\,\pi, \mu_1, \log\sigma_1, \mu_2, \log\sigma_2)$. Convert to the original scale with the delta method: multiply by the Jacobian $J = \operatorname{diag}(\hat\pi(1-\hat\pi), 1, \hat\sigma_1, 1, \hat\sigma_2)$, giving $JVJ'$. SEs on the original scale were about $(0.014, 0.014, 0.017, 0.113, 0.114)$. If you optimize directly on the original scale, no adjustment is needed.

**C6b.** Three-component mixture (60 random starts, BFGS), ordered to match slide 20.23:
weights $\approx (0.516, 0.062, 0.422)$, means $\approx (0.027, -0.354, 0.115)$, SDs $\approx (1.169, 3.706, 0.482)$, $LL \approx -6879.2$.
This matches the slide output ($\hat\pi$ 0.51667, 0.06161, 0.42172; $\hat\mu$ 0.02701, -0.35370, 0.11468; $\hat\sigma$ 1.1689, 3.7061, 0.4818; LL -6879).
BIC $\approx 13825.9$ ($K = 8$, $n = 4634$), compared with $\approx 13929.8$ for two components and $\approx 15521.9$ for the normal. The three-component model has the lowest BIC.
Note: slide 20.23 prints "BIC3 -103.9". That is the BIC *difference* between the three-component mixture and the two-component mixture ($13825.9 - 13929.8 \approx -103.9$), not the BIC itself.

**C7.** $p_j(\theta) = e^{\theta-b_j}/(1+e^{\theta-b_j})$, $LL(\theta) = \sum_j \ln[y_jp_j(\theta) + (1-y_j)(1-p_j(\theta))]$. With $\theta = 1, b_j = 0$: $e/(1+e) \approx 0.731$.

## Part D

**D1.** The product of many densities can underflow to zero, and sums are easier to differentiate.

**D2.** $\theta^{(m+1)} = \theta^{(m)} - H(\theta^{(m)})^{-1}g(\theta^{(m)})$. It maximizes the second-order Taylor approximation of $LL$ around the current point: set $g + H(\theta - \theta^{(m)}) = 0$ and solve.

**D3.** Bracket the maximum with $g(\theta_1) > 0$ and $g(\theta_2) < 0$. Evaluate $g$ at the midpoint. If it is about 0, stop. If it is positive, move the left endpoint to the midpoint; otherwise move the right endpoint.

**D4.** $LR = 2[LL(\hat\theta_{MLE}) - LL(\hat\theta_{restricted})] \sim \chi^2(q)$. It requires nested models.

**D5.** $\widehat{\operatorname{Var}}(\hat\theta) = -H(\hat\theta)^{-1}$. Take the square roots of the diagonal. $Z = (\hat\theta_k - a_k)/SE(\hat\theta_k) \sim N(0,1)$, with $p = 2\cdot\text{pnorm}(-|Z|)$.

**D6.** $\text{AIC} = -2LL + 2K$, $\text{BIC} = -2LL + K\ln n$. Choose the lowest. Use them to compare models when the LR test does not apply, for example non-nested models.

