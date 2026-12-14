# Lecture 14 Time Series Short Answer Questions

Source: Canvas page, ECON 5021, updated 2026-12-13T18:00:57Z.

# Question #1

Consider the linear time-series regression model

$$
y_t = x_t'\beta + \varepsilon_t
$$

The mean independence assumption is

$$
\mathrm{E}(\varepsilon_t \mid x_t) = \mathrm{E}(\varepsilon_t)
$$

- Let $X$ denote the full matrix
of regressors for $T$ observations.
State the strict exogeneity assumption in equation form and explain its
practical meaning.

- Explain why, with randomly sampled cross-sectional data, mean
independence implies strict exogeneity.

- Consider a time-series regression in which $y_t$ is the rate of bank loan defaults and
$x_t$ is bank lending standards.
Explain how strict exogeneity could fail even if mean independence
holds.

- Assuming weak dependence, suppose mean independence holds but
strict exogeneity does not. What can we conclude about the unbiasedness
and consistency of OLS? How would your conclusions change if mean
independence also failed?

# Question #2

Consider the time-series process $$
\{\ldots,y_{t-2},y_{t-1},y_t,y_{t+1},y_{t+2},\ldots\}
$$

- Explain what it means for this process to be strictly
stationary.

- Explain what it means for this process to be covariance
stationary.

- Explain what it means for this process to exhibit weak
dependence.

# Question #3

Recall that covariance is linear in both arguments. For random
variables $X_1,X_2,Z_1$ and constants
$a_0,a_1,a_2$,

$$
\begin{aligned}
&\mathrm{Cov}(a_0+a_1X_1+a_2X_2,\;Z_1)\\
&=\mathrm{Cov}(a_0,Z_1)
+\mathrm{Cov}(a_1X_1,Z_1)
+\mathrm{Cov}(a_2X_2,Z_1).
\end{aligned}
$$

Consider the AR(1) model

$$
y_t = \alpha + \rho y_{t-1} + \varepsilon_t
$$

where $\varepsilon_t$ is an i.i.d.
disturbance with mean zero. Assume $y_t$ is covariance stationary.

- Substitute the AR(1) model for $y_t$ in

$$
\mathrm{Cov}(y_t,y_{t-1}).
$$

Using the covariance property above, expand the expression into three
terms. State the value of each term using the assumptions of the model,
and simplify your result.

- Using your answer from Part (a), show that

$$
\mathrm{Cor}(y_t,y_{t-1})=\rho.
$$

- Using the results from Parts (a) and (b), show that

$$
\mathrm{Cor}(y_t,y_{t-2})=\rho^2.
$$
