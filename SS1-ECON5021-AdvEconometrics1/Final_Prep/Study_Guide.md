# ECON 5021 Final Study Guide: Unit 3 (Time Series) and Unit 4 (Maximum Likelihood)

Advanced Econometrics I, Fall 2026 (Jonathan James).

This guide is built from the course lecture notes `Lecture_Notes/lectureECON5021.pdf` (Lectures
13-20), the syllabus, the instructor's Canvas announcements (all 16, read directly from Canvas on
Dec 13), the Unit 3 Data Analysis Sample, and the Lecture 14 and 15 short-answer pages.
See [Announcements/announcements.md](Announcements/announcements.md).

## Exam structure (announcement "Final Exam / Course Grading", Dec 10)

> I am going to structure the final exam period into three parts. Part A and B comprise the Unit #3 exam and Part C goes to Unit #4
>
> Part A: Computer based 15 multiple choice questions (similar to 1-12 on the practice) (30 minutes)
>
> Part B: 2-3 Time-series short-answer (25 minutes)
>
> Part C: Computer based 20-25 multiple choice maximum likelihood (75 minutes)

The announcement also relabels the final "the Unit 3 and Unit 4 exam", worth 40%. The syllabus had
called the final comprehensive.

**Practice (found on Canvas Dec 13):** "Unit 3 Data Analysis Sample v1.pdf" is in the Canvas Unit 3
module (`Exercises/`, linked in `Final_Prep/Practice/`). It has 15 computer-based multiple choice
questions: 1-4 heteroskedasticity (Breusch-Pagan, HC0 SE) on k401ksubs, 5-7 firm fixed effects with
clustered SE on jtrain, 8-11 AR(1) estimation, half-life, a half-life hypothesis test and the
long-run mean on FRED data, and 12-15 a time-series regression with conventional and HAC t-statistics
and the residual ACF. My worked solutions are in
[Practice/Unit3_Sample_Worked_Solutions.md](Practice/Unit3_Sample_Worked_Solutions.md); no official key was posted.

**Part B short answers (found on Canvas Dec 13):** short-answer pages for Lecture 14 (Time Series)
and Lecture 15 (Persistence), with solutions pages, are in the Unit 3 module and saved in
`Exercises/Short_Answers/`. Several posted solutions say only "See lecture notes"; my worked
answers for those are in [Practice/PartB_Short_Answers_Worked.md](Practice/PartB_Short_Answers_Worked.md).
No short-answer pages for Lectures 13, 16 or 17 are posted.

**Dates (announcement "Final Exam", Dec 6):** "The university scheduled final exam for ECON 5021 is
Friday 12/18 at 7:00 AM." and "I am going to hold an alternative final exam time on Monday 12/14 at
10:00 AM." Which sitting you are in is not recorded in the sources available here.

**Computer parts:** earlier exams required coding "from scratch" (Sep 17 announcement). The
computer-based multiple choice parts will likely ask you to run R on data and choose the right
answer, as in the Unit 1 and Unit 2 data analysis parts.

### Topic map
| Unit | Lectures |
| --- | --- |
| Unit 3: Time Series | 13 Extensions of the LRM (robust and clustered SE, fixed effects); 14 Analysis of Time Series Data; 15 Time Series Persistence; 16 Inference and Dynamic Models; 17 Vector Autoregressive Models |
| Unit 4: Maximum Likelihood | 18 Maximum Likelihood Estimation; 19 Numerical Optimization; 20 Inference with Maximum Likelihood |

Lecture 13 is grouped with Unit 3 here because its robust, clustered and fixed-effects material
leads into the time-series lectures. The Unit 3 Data Analysis Sample confirms this: its questions
1-7 are on heteroskedasticity, robust SE, fixed effects and clustered SE. The syllabus lists
Unit 3 as "Time Series Econometrics (5 lectures)" and Unit 4 as "Maximum Likelihood and
Computational Estimation (5 lectures)", without lecture numbers.

---

## Unit 3, Part 1: Lecture 13, Extensions of the LRM

### Generalized LRM
$$Y = X\beta + \varepsilon, \quad E(\varepsilon \mid X) = 0, \quad \operatorname{Var}(\varepsilon \mid X) = \Sigma$$
- If homoskedasticity ($\operatorname{Var}(\varepsilon_i\mid X)=\sigma^2$) or non-autocorrelation fails, the usual OLS standard errors are generally wrong, so confidence intervals and tests are wrong.
- OLS stays unbiased but is no longer guaranteed to be MVLUE. $R^2$ is still a valid measure of in-sample fit.

### OLS variance (sandwich form)
$$\operatorname{Var}(b \mid X) = (X'X)^{-1} X' E(\varepsilon\varepsilon' \mid X) X (X'X)^{-1}$$

### Heteroskedasticity-robust (Huber-White) SE
Estimate the middle matrix with squared residuals, $\hat\Sigma = \operatorname{diag}(e_1^2,\dots,e_n^2)$:
$$\widehat{\operatorname{Var}}(b\mid X) = \frac{n}{n-K}(X'X)^{-1} X'\hat\Sigma X (X'X)^{-1}$$
You do not need to estimate each $\sigma_i^2$ separately. In R: `vcovHC()`.

### Breusch-Pagan test
$H_0$: $\operatorname{Var}(\varepsilon_i\mid X)=\sigma^2$. Regress squared residuals on the regressors:
$e_i^2 = \delta_1 + \delta_2 x_{i2} + \dots + \delta_K x_{iK} + v_i$. Under $H_0$,
$$LM = n R_e^2 \sim \chi^2_{K-1}$$
In practice, the notes say we often skip testing and just use robust SE.

### Cluster-robust SE (panel data)
With $G$ groups:
$$\widehat{\operatorname{Var}}(b\mid X) = \frac{G}{G-1}\frac{n-1}{n-K}(X'X)^{-1}\left(\sum_{g=1}^G X_g' e_g e_g' X_g\right)(X'X)^{-1}$$
This allows arbitrary correlation within groups and assumes independence across groups.

### Why not estimate $\Sigma$ with $ee'$?
Because OLS imposes $X'e = 0$, so $(X'X)^{-1}X'ee'X(X'X)^{-1} = 0$. Some restrictions on $\Sigma$ are needed.

### Fixed effects
$$y_{it} = x_{it}'\beta + \alpha_i + \varepsilon_{it}$$
- $\alpha_i$ captures all time-invariant characteristics of unit $i$.
- Estimation: include group dummies, or **demean** (partial out): $y_{it} - \bar y_i = (x_{it}-\bar x_i)'\beta + (\varepsilon_{it}-\bar\varepsilon_i)$.
- Corollary 1: groups with one observation contribute nothing.
- Corollary 2: variables that do not vary within groups cannot be included, because they are collinear with the fixed effects.
- FE uses within-unit variation. The between estimator uses across-unit variation.

---

## Unit 3, Part 2: Lecture 14, Analysis of Time Series Data

- A time-series process $\{y_t\}$ is ordered in time, and observations can be correlated: $\operatorname{Cov}(y_{t+1}, y_t)\ne 0$.
- We see **one realization** of the process. This is the central challenge.
- Two goals: causal relationships with time-series data, and forecasting.
- Time-series models are often estimated by OLS, but many are biased in finite samples. The focus is on **consistency** and correct standard errors.

### Strict exogeneity vs consistency
- Unbiasedness needs **strict exogeneity**: $E(\varepsilon_i \mid x_1,\dots,x_n) = 0$. This is hard to establish in time series. For example, the Fed may change interest rates in response to past GDP shocks, so $E(\varepsilon_{t-1}\mid \text{int}_t) \ne E(\varepsilon_{t-1})$.
- Consistency needs only $E(X'\varepsilon/n) = 0$, i.e. $\operatorname{Cov}(x_t,\varepsilon_t)=0$ (contemporaneous).

### Stationarity and weak dependence
- **Strict stationarity:** the joint distribution is unchanged by a time shift.
- **Covariance stationarity:** $E(y_t)=\mu$ constant, $\operatorname{Var}(y_t)=\sigma^2$ constant, and $\operatorname{Cov}(y_t,y_{t-h})=\gamma_h$ depends only on the lag.
- **Weak dependence:** $\operatorname{Cov}(x_t, x_{t+h}) \to 0$ as $h\to\infty$.
- With stationarity and sufficiently weak dependence, time-series versions of the LLN and CLT hold, which gives OLS consistency and asymptotic normality.

### AR(1)
$$y_t = \rho y_{t-1} + \varepsilon_t, \qquad \operatorname{Cor}(y_t, y_{t-h}) = \rho^h$$
If $|\rho|<1$, the process is stationary and weakly dependent. OLS of $y_t$ on $y_{t-1}$ is **biased but consistent**: $y_{t-1}$ is correlated with the past disturbance $\varepsilon_{t-1}$. The bias is worse when $|\rho|$ is close to 1.

---

## Unit 3, Part 3: Lecture 15, Time Series Persistence

### AR(p) and AR(1) with intercept
$$y_t = \alpha + \rho_1 y_{t-1} + \dots + \rho_p y_{t-p} + \varepsilon_t, \qquad y_t = \alpha + \rho y_{t-1} + \varepsilon_t$$
- $\rho$ measures a **predictive** relationship, not a causal effect.
- Unemployment example: $\hat y_t = 0.1696 + 0.9702\, y_{t-1}$.

### Propagation of shocks
A shock $s$ periods ago contributes $\rho^s \varepsilon_{t-s}$ to $y_t$.
- $\rho = 0$: past shocks have no effect. $\rho = 1$: shocks are permanent. $0<\rho<1$: shocks die out gradually.

### Half-life
$$\rho^h = 0.5 \Rightarrow h = \frac{\ln 0.5}{\ln \rho}$$
Unemployment: $\ln 0.5 / \ln 0.9702 \approx 22.9$ months.

### Long-run mean and mean reversion
$$\mu = \frac{\alpha}{1-\rho}, \qquad y_t - \mu = \rho(y_{t-1}-\mu) + \varepsilon_t$$
$\rho$ is the share of last period's deviation from the mean that persists.

### Nonstationarity
- $\rho = 1$: **random walk with drift**, $y_t = \alpha + y_{t-1} + \varepsilon_t$. Shocks are permanent.
- Stock prices approximate a random walk. Stock returns are stationary.
- **Spurious regression:** regressing two unrelated nonstationary series (for example two independent random walks) can give a high $R^2$ and significant coefficients.

### Transformations
First differences, logs, log differences (percentage changes). Also consider nominal vs real, deterministic trends ($y_t = \alpha + \delta t + \varepsilon_t$, trend stationarity), and seasonal adjustment.

---

## Unit 3, Part 4: Lecture 16, Inference and Dynamic Models

### Serial correlation and HAC
- Phillips curve example: $\widehat{\text{infl}}_t = 5.068 - 0.484\,\text{unemp}_t$. Inflation is persistent, so the disturbances can be serially correlated, for example $\varepsilon_t = \rho\varepsilon_{t-1} + \nu_t$.
- Check residuals with the ACF, $\operatorname{Cor}(\hat\varepsilon_t, \hat\varepsilon_{t-s})$: `acf(residuals(mdl), lag.max = 36)`.
- **HAC (Newey-West) SE** account for heteroskedasticity and serial correlation. They change SE, not coefficients. In R: `vcovHAC()`.
- With scores $g_t = x_t\hat\varepsilon_t$:
$$\hat\Sigma = \sum_{t=1}^T g_t g_t' + \sum_{s=1}^L w_s \sum_{t=s+1}^T \left(g_t g_{t-s}' + g_{t-s} g_t'\right), \qquad w_s = 1 - \frac{s}{L+1}$$

### Finite distributed lag model, FDL(q)
$$y_t = \alpha + \delta_0 x_t + \delta_1 x_{t-1} + \dots + \delta_q x_{t-q} + \varepsilon_t$$
- $\delta_0$ is the **impact propensity** (contemporaneous effect of a one-unit increase in $x_t$).
- $\delta_j$ is the delayed effect $j$ periods later, for a one-time change in $x$.
- **Cumulative effect** after $s$ periods: $D_s = \sum_{j=0}^s \delta_j$.
- **Long-run propensity:** $LRP = \sum_{j=0}^q \delta_j$, the permanent effect of a permanent one-unit increase in $x$.

---

## Unit 3, Part 5: Lecture 17, Vector Autoregressions

- Macro variables (inflation, unemployment, interest rates) are jointly determined. $z_t = (\text{infl}_t, \text{unemp}_t, \text{FFR}_t)'$.
- **Structural VAR(1):** each variable depends on contemporaneous values of the others. Contemporaneous regressors are endogenous (simultaneity), so OLS is generally inconsistent.
- **Reduced-form VAR(1):** $z_t = c + A_1 z_{t-1} + e_t$. From $B_0 z_t = \alpha + B_1 z_{t-1} + \varepsilon_t$: $c = B_0^{-1}\alpha$, $A_1 = B_0^{-1}B_1$, $e_t = B_0^{-1}\varepsilon_t$.
- **VAR(p):** $z_t = c + A_1 z_{t-1} + \dots + A_p z_{t-p} + e_t$. Estimate by OLS equation by equation, or jointly: $\hat B = (X'X)^{-1}X'Y$, with $Y$ of size $T\times J$ and $X$ of size $T\times(1+Jp)$.
- Uses: data description, forecasting, counterfactual analysis (IRFs).

### Cholesky identification and IRFs
- $\operatorname{Var}(e_t) = \Sigma = PP'$, with $P$ lower triangular. Write $e_t = P\eta_t$ with $\operatorname{Var}(\eta_t) = I$.
- The ordering imposes restrictions on contemporaneous effects. A variable does not respond contemporaneously to shocks ordered after it.
- IRF for a VAR(1): $IRF(h) = A_1^h P\eta$.
- A one-standard-deviation monetary policy shock $\eta = (0,0,1)'$ raises FFR by $p_{33}$ on impact and has no contemporaneous effect on inflation or unemployment under the ordering (infl, unemp, FFR).

### Forecasting
$$\hat z_{T+1} = \hat c + \hat A_1 z_T, \qquad \hat z_{T+2} = \hat c + \hat A_1 \hat z_{T+1}, \dots$$
Counterfactual: $\hat z_{T+h}^{\text{shock}} = \hat z_{T+h}^{\text{baseline}} + IRF(h)$.

---

## Unit 4, Part 1: Lecture 18, Maximum Likelihood Estimation

### Principle
Choose the parameter values that make the observed data most likely under an assumed
distribution. Steps: (1) build the likelihood from the distribution, (2) plug in the data, (3)
maximize, usually numerically.

For independent observations:
$$L(\theta) = \prod_{i=1}^n f(x_i\mid\theta), \qquad LL(\theta) = \sum_{i=1}^n \ln f(x_i\mid\theta), \qquad \hat\theta = \arg\max_\theta LL(\theta)$$

### Why the log-likelihood
- The product of many small densities can underflow to zero.
- Sums are easier to differentiate than products.
- A strictly increasing transformation does not move the maximum.

### Exponential example (waiting times)
$f(x_i\mid\lambda) = \lambda e^{-\lambda x_i}$, so $LL(\lambda) = n\ln\lambda - \lambda\sum x_i$ and $\hat\lambda = 1/\bar x$.

### Normal example
$$f(x\mid\mu,\sigma^2) = \frac{1}{\sqrt{2\pi\sigma^2}}\exp\left(-\frac{(x-\mu)^2}{2\sigma^2}\right)$$
The MLE of the variance divides by $n$ instead of $n-1$, so it is biased downward in finite samples.

### Pros and cons (from the notes)
- Pros: flexible, links economic and estimated parameters, consistent, asymptotically normal, asymptotically efficient.
- Cons: finite-sample bias, requires a correctly specified distribution (efficiency costs robustness).

### ARCH(1)
$$r_t = \mu + \varepsilon_t,\quad \varepsilon_t\sim N(0,\sigma_t^2),\quad \sigma_t^2 = \omega + \alpha\varepsilon_{t-1}^2$$
- Estimate $\mu, \omega, \alpha$ by MLE with `dnorm`.
- Restrictions: $\omega > 0$, $0<\alpha<1$. Enforce them by reparameterizing: $\omega = \exp(\text{par}[2])$, $\alpha = \exp(\text{par}[3])/(1+\exp(\text{par}[3]))$.
- Volatility forecast: $\hat\sigma_{T+1}^2 = \hat\omega + \hat\alpha e_T^2$.

---

## Unit 4, Part 2: Lecture 19, Numerical Optimization

- Iterative methods start from $\theta^{(0)}$ and look for $LL(\theta^{(m+1)}) > LL(\theta^{(m)})$.
- **Gradient** $g(\theta)$: at the maximum, $g(\hat\theta) = 0$.
- Numerical derivative: $f'(z_0) \approx [f(z_1)-f(z_0)]/(z_1-z_0)$. If the step is too big the approximation is poor; if it is too small, rounding error is large. Rule of thumb: $\Delta z = \sqrt{\text{machine precision}}\cdot\operatorname{sign}(z_0)\cdot\max(|z_0|,1)$.

### Bisection (one parameter)
Bracket the maximum with $g(\theta_1) > 0$ and $g(\theta_2) < 0$. Let $\theta = (\theta_1+\theta_2)/2$. If $g(\theta)\approx 0$, stop. If $g(\theta) > 0$, set $\theta_1 = \theta$; otherwise set $\theta_2 = \theta$.

### Newton-Raphson
Second-order Taylor approximation around $\theta^{(0)}$:
$$Q(\theta) = LL(\theta^{(0)}) + g(\theta^{(0)})'(\theta-\theta^{(0)}) + \tfrac12 (\theta-\theta^{(0)})' H(\theta^{(0)})(\theta-\theta^{(0)})$$
$$\theta^{(1)} = \theta^{(0)} - H(\theta^{(0)})^{-1} g(\theta^{(0)})$$
Issues: may fail to converge, derivatives take time to derive, and the numerical Hessian is expensive.

### Quasi-Newton (BFGS)
Approximate the inverse Hessian with $B$: $\theta^{(m+1)} = \theta^{(m)} - \lambda B^{(m)} g(\theta^{(m)})$, with step size $\lambda$.

### Convergence criteria
$g(\theta^{(m)})\approx 0$, small change in parameters, or small change in $LL$.

### Rasch (1PL) model
$$p_j(\theta) = \frac{\exp(\theta - b_j)}{1+\exp(\theta - b_j)}, \qquad LL(\theta) = \sum_{j=1}^J \ln\left[y_j p_j(\theta) + (1-y_j)(1-p_j(\theta))\right]$$
$\theta$ is student ability and $b_j$ is the known difficulty of item $j$. The data are in `Exercises/LSAT.rds`.

### Practical issues
Local vs global maxima (try different starts); constraints (reparameterize and optimize without constraints); `optim()` **minimizes** by default, so minimize the negative log-likelihood. Options: `gr`, `method`, `control`.

---

## Unit 4, Part 3: Lecture 20, Inference with Maximum Likelihood

### Likelihood ratio test
$$LR = 2\left[LL(\hat\theta_{MLE}) - LL(\hat\theta_{restricted})\right] \sim \chi^2(q)$$
$q$ is the number of restrictions. Only for **nested** models. Example: $y = (1,1,1,1,0)$, $\hat\theta = 2.809$, $LL(\hat\theta) = -1.69$, testing $H_0:\theta = 0$.

### Sampling distribution
$$\hat\theta \overset{a}{\sim} N\left(\theta_0, I(\theta_0)^{-1}\right), \qquad I(\theta_0) = -E_0\left[\frac{\partial^2 LL(\theta_0)}{\partial\theta\,\partial\theta'}\right]$$
In practice $\widehat{\operatorname{Var}}(\hat\theta) = -H(\hat\theta)^{-1}$, with $H$ the Hessian of the log-likelihood (from `optim`).
SE are the square roots of the diagonal elements. Test one parameter with
$$Z = \frac{\hat\theta_k - a_k}{SE(\hat\theta_k)} \sim N(0,1), \qquad p = 2\cdot\text{pnorm}(-|Z|)$$

### Mixture of normals
$$y \sim \pi N(\mu_1,\sigma_1^2) + (1-\pi)N(\mu_2,\sigma_2^2), \qquad \theta = \{\pi, \mu_1, \sigma_1, \mu_2, \sigma_2\}$$
Daily returns (`Exercises/VT.rds`) are more concentrated near zero and have heavier tails than a normal. A mixture fits better. The Dec 1 announcement mentions a three-component mixture for VT returns.
Testing $H_0: \mu_1 = \mu_2$: let $\hat\gamma = \hat\mu_1 - \hat\mu_2$, with
$$\operatorname{Var}(\hat\gamma) = \operatorname{Var}(\hat\mu_1) + \operatorname{Var}(\hat\mu_2) - 2\operatorname{Cov}(\hat\mu_1,\hat\mu_2)$$

### AIC and BIC (non-nested models)
$$\text{AIC} = -2LL(\hat\theta) + 2K, \qquad \text{BIC} = -2LL(\hat\theta) + K\ln n$$
Choose the model with the **lowest** value. The Nov 30 announcement asks whether the replicated paper discussed AIC or BIC.

---

## Standard problem types to practice

1. **Computer MCQ (Unit 3):** load data, estimate AR or FDL models with `lm`, compare default and HAC or robust SE (`vcovHAC`, `vcovHC`, `coeftest`), compute half-life and long-run mean, compute cumulative and long-run effects, inspect residual ACF, estimate a VAR and forecasts.
2. **Time-series short answer:** derive the half-life or long-run mean; explain why OLS is biased but consistent in an AR(1); explain strict exogeneity vs consistency; explain spurious regression; write the Newey-West formula; interpret FDL coefficients; explain why structural VARs cannot be estimated by OLS and how reduced-form VARs and Cholesky ordering help.
3. **Computer MCQ (MLE):** write a log-likelihood function, minimize its negative with `optim`, get the Hessian (`optim(..., hessian=TRUE)`), compute SE from $-H^{-1}$, do z-tests and LR tests, compute AIC/BIC, fit mixtures with constraints via reparameterization (for example $\pi$ through a logistic transform), and estimate ARCH.

## Common pitfalls
- Using conventional SE when errors are heteroskedastic or serially correlated.
- Interpreting $\rho$ in an AR(1) as causal.
- Using the half-life formula when $\rho \ge 1$ or $\rho \le 0$.
- Forgetting that `optim` minimizes.
- Dropping the covariance term when computing $\operatorname{Var}(\hat\mu_1 - \hat\mu_2)$.
- Using the LR test for non-nested models. Use AIC/BIC instead.
- Sign errors in IRFs from the Cholesky ordering.

## Review files
- Lectures 13-20: `Final_Prep/Lectures/lectureECON5021.pdf`
- Data: `Final_Prep/Data/VT.rds`, `Final_Prep/Data/LSAT.rds`
- Format reference for computer MCQ and short answer: `Final_Prep/Earlier_Unit_Prep/Exam2_Unit2/` (Unit 2 practice exams and keys). These cover Unit 2 content, but they show the exam style.
- Instructor's Unit 3 sample: `Final_Prep/Practice/Unit 3 Data Analysis Sample v1.pdf`, with worked solutions `Practice/Unit3_Sample_Worked_Solutions.md`
- Instructor's Unit 4 sample (updated 20Q): `Final_Prep/Practice/Unit 4 Data Analysis Sample v1.pdf`, with worked solutions `Practice/Unit4_Sample_Worked_Solutions.md`
- Consolidated Data Analysis hub (Part A Q1-15 + Part C Q16-35): [Data_Analysis/](Data_Analysis/) (`ECON5021_Final_DA_StudyGuide.pdf`, `ECON5021_Final_DA_*.pdf`, `practice_final_da_*.r`)
- Part B short answers: `Exercises/Short_Answers/Lecture_14_*` and `Lecture_15_*`, plus `Practice/PartB_Short_Answers_Worked.md`
- Extra 19Q drill & proofs: [Exam_Final_19Q/](Exam_Final_19Q/), [Proofs/](Proofs/)


## Added Dec 14, 2026

- **Unit 4 Data Analysis Sample** (`Exercises/Unit 4 Data Analysis Sample v1.pdf`, added to Canvas Dec 14): 13 MCQ. Q1-5 ARCH(1) MLE on GS daily returns; Q6-8 a density f(x|theta) = (theta x 4.3) x^(theta-1) (1 - x^theta)^(4.3-1); Q9-13 exponential MLE, SE, z-test and p-value. Practice files, keys and variants A-C are in [Exam4_Unit4/](Exam4_Unit4/).
- **Proofs and short answers:** [Proofs/ECON5021_Final_Proofs_Key.pdf](Proofs/ECON5021_Final_Proofs_Key.pdf) covers the only six Part B questions that can appear: Canvas Lecture 14 Q1-Q3 and Lecture 15 Q1-Q3. Red is the minimum answer to memorize; blue is optional reasoning. [Proofs/ECON5021_Final_Proofs_Questions.pdf](Proofs/ECON5021_Final_Proofs_Questions.pdf) is the blank version.

## Updated Dec 15, 2026: new Unit 4 Data Analysis Sample (20 questions)

- The instructor updated `Exercises/Unit 4 Data Analysis Sample v1.pdf` (same exam ID 26121400001; PDF compiled Dec 15, 12:26 PM PT; 8 pages). It now has **20 MCQ**, and the answer sheet covers 1-20. It replaces the Dec 14 version (13 MCQ), which is kept in git history.
- Q1-5 ARCH(1) MLE, now on AAPL daily returns, Jul 07, 2024 to Dec 14, 2026: average return; alpha hat; unconditional variance omega/(1 - alpha); day of highest conditional volatility; next-day conditional sd.
- Q6-9 new density f(x|theta) = sqrt(2)/(theta sqrt(pi)) exp(-x^2/(2 theta^2)), 6 observations: listed theta with the largest log-likelihood; log-likelihood at theta = 3.6; derivative of the log-likelihood at theta = 3.6 (-n/theta + sum(x^2)/theta^3); theta hat = sqrt(mean(x^2)). The old density (theta x 4.3) x^(theta-1) (1 - x^theta)^(4.3-1) is gone.
- Q10-14 exponential MLE with 5 observations: log-likelihood at lambda = 0.89; lambda hat; SE; z and two-sided p for H0: lambda = 1.5.
- Q15-20 new: two-component normal mixture on XLE daily returns, Dec 22, 2021 to Dec 15, 2026, component 1 fixed at N(-0.677, 2.85^2): sample average; log-likelihood if all returns come from component 1; pi1 hat; restricted maximum log-likelihood with mu2 = -0.677; LR = 2(LL_ur - LL_r) ~ chi^2(1); most stringent significance level. Fit it with logit(pi1) and log(sigma2) from several starting values.
- Practice files, keys and self-made variants A-C (same 20 question types and function order) are in [Exam4_Unit4/](Exam4_Unit4/), and consolidated 35-question Part A + Part C exams and an operational R study guide are in [Data_Analysis/](Data_Analysis/) (with worked solutions in [Practice/Unit4_Sample_Worked_Solutions.md](Practice/Unit4_Sample_Worked_Solutions.md)).
- Question counts: the Dec 10 announcement gives Part A 15 computer MCQ, Part B 2-3 time-series short answers, and Part C 20-25 computer MCQ on maximum likelihood. The Unit 3 sample has 15 questions and the updated Unit 4 sample has 20.
