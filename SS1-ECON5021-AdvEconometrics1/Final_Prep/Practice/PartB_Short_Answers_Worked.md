# ECON 5021 Part B practice: Lecture 14 and 15 short answers

The Dec 10 announcement says: "I'll have all of the short-answers that might show up in Part B by the
end of today." Canvas now has short-answer pages for Lecture 14 (Time Series) and Lecture 15
(Persistence) in the Unit 3 module, each with a solutions page. They are saved in
`Exercises/Short_Answers/`:

- `Lecture_14_Time_Series_Short_Answer_Questions.md` and `..._Solutions.md`
- `Lecture_15_Persistence_Short_Answer_Questions.md` and `..._Solutions.md`

The posted solutions answer Lecture 14 Question 3 and Lecture 15 Question 2(c)-(d) and Question 3(b).
The other posted solutions say only **"See lecture notes."**

> **Everything in this file is my own solution, not the instructor's.** It is written from the lecture
> notes (`Lecture_Notes/lectureECON5021.pdf`, Lectures 14-15). Try each question before reading.

## Lecture 14, Question 1: strict exogeneity

Model $y_t = x_t'\beta + \varepsilon_t$. Mean independence: $E(\varepsilon_t \mid x_t) = E(\varepsilon_t)$.

**(a) Strict exogeneity.** $E(\varepsilon_t \mid X) = E(\varepsilon_t)$ for all $t$, where $X$ holds the regressors for all $T$ periods.
The error in period $t$ is mean independent of the regressors in every period, past, present and future. In practice it rules out feedback from current errors to future regressors.

**(b) Cross-sectional data.** With a random sample, observation $i$'s error has nothing to do with other observations' regressors, so conditioning on all rows of $X$ adds nothing beyond conditioning on $x_i$. Mean independence then implies strict exogeneity.

**(c) How strict exogeneity can fail while mean independence holds.** Example from the solutions page: $y_t$ is electricity consumption and $x_t$ is the electricity price. (The question page uses bank loan defaults and lending standards.) If a shock to consumption today leads price setters or regulators to change prices (or lending standards) in later periods, then $\varepsilon_t$ is correlated with $x_{t+1}$. The current error is still mean independent of the current $x_t$, but not of future regressors, so strict exogeneity fails.

**(d) Bias and consistency.** If mean independence holds but strict exogeneity fails, OLS can be biased in finite samples, because the finite-sample bias argument uses strict exogeneity. With weak dependence, OLS is still consistent and asymptotically normal. If mean independence also fails, OLS is inconsistent.

## Lecture 14, Question 2: stationarity and weak dependence

**(a) Strict stationarity.** For any $h$, $k$ and times $t_1, \dots, t_k$, the joint distribution of $(y_{t_1}, \dots, y_{t_k})$ equals that of $(y_{t_1+h}, \dots, y_{t_k+h})$. The whole distribution is unchanged by a time shift.

**(b) Covariance stationarity.** $E(y_t) = \mu$ constant, $\operatorname{Var}(y_t) = \sigma^2 < \infty$ constant, and $\operatorname{Cov}(y_t, y_{t+h}) = \gamma_h$ depends only on the lag $h$.

**(c) Weak dependence.** $y_t$ and $y_{t+h}$ become "almost independent" as $h \to \infty$; for covariance-stationary series, $\operatorname{Corr}(y_t, y_{t+h}) \to 0$ as $h \to \infty$. It lets laws of large numbers and central limit theorems apply to time-series averages.

## Lecture 14, Question 3 (posted solution)

$\operatorname{Cov}(y_t, y_{t-1}) = \rho\operatorname{Var}(y_t)$, so $\operatorname{Cor}(y_t, y_{t-1}) = \rho$ and $\operatorname{Cor}(y_t, y_{t-2}) = \rho^2$.

## Lecture 15, Question 1: AR(2) and deviations from the mean

$y_t = \alpha + \rho_1 y_{t-1} + \rho_2 y_{t-2} + \varepsilon_t$.

**(a)** Take expectations. Since $E(\varepsilon_t) = 0$,
$$\mu_t = \alpha + \rho_1\mu_{t-1} + \rho_2\mu_{t-2}.$$

**(b)** Suppose stationarity, so $\mu = \alpha + \rho_1\mu + \rho_2\mu$. Subtract from the AR(2):
$$y_t - \mu = \rho_1(y_{t-1} - \mu) + \rho_2(y_{t-2} - \mu) + \varepsilon_t.$$
The predicted deviation is $E(y_t - \mu \mid \text{past}) = \rho_1(y_{t-1}-\mu) + \rho_2(y_{t-2}-\mu)$. Holding $y_{t-2}-\mu$ fixed, a one-unit increase in $y_{t-1}-\mu$ changes the predicted deviation by $\rho_1$.

## Lecture 15, Question 2: random walk with drift

**(a)** $y_t = \alpha + y_{t-1} + \varepsilon_t$, with $\varepsilon_t$ i.i.d. mean zero, variance $\sigma^2$.

**(b) Half-life.** A random walk is the AR(1) with $\rho = 1$. Then $\rho^h = 1$ for every $h$, so $\rho^h = 0.5$ never holds: the half-life is infinite. A shock never dies out; it permanently shifts all future values of $y_t$.

**(c) (posted solution)** $y_t = y_0 + t\alpha + \sum_{s=1}^t \varepsilon_s$.

**(d) (posted solution, completed)** $E(y_t) = y_0 + t\alpha$ and $\operatorname{Var}(y_t) = t\sigma^2$. Even with $\alpha = 0$, the variance grows with $t$, so it is not constant and the process is not covariance stationary. With $\alpha \ne 0$ the mean also changes with $t$.

## Lecture 15, Question 3: spurious regression and detrending

**(a)** If both series trend over time (for example both grow), a regression of one on the other can show a large and statistically significant $\hat\beta$ even though neither causes the other. The common trend produces the correlation. Trending series are not weakly dependent, so the usual inference does not apply.

**(b) (posted solution)** Include the intercept and trend in $Z$ and use the residual maker $M_t = I - Z(Z'Z)^{-1}Z'$. Multiplying the model $Y = \alpha\mathbf 1 + X\beta + \kappa t + \varepsilon$ by $M_t$ gives $M_tY = M_tX\beta + M_t\varepsilon$, because $M_t\mathbf 1 = 0$ and $M_tt = 0$. $M_tY$ and $M_tX$ are the detrended variables. By the partialling-out property, regressing detrended $Y$ on detrended $X$ gives the same slope as the regression that includes the trend, so $\hat\delta_1 = \hat\beta$.

**(c)** Not necessarily. Detrending removes a linear trend only. If the series are driven by stochastic trends (random-walk-type behavior), or by trends that are not linear, removing a linear trend can leave the spurious correlation. Differencing is the usual alternative for stochastic trends (Lecture 15, transformations).

