# Lecture 15 Persistence Short Answer Questions

Source: Canvas page, ECON 5021, updated 2026-12-13T18:00:58Z.

# Question #1

Consider the AR(2) model

$$
y_t = \alpha + \rho_1 y_{t-1} + \rho_2 y_{t-2} + \varepsilon_t
$$

Assume the disturbances are independent with mean zero. Let $\mu_t = \mathrm{E}(y_t)$ denote the
unconditional mean of $y_t$.

- Derive an expression for $\mu_t$ in terms of the model parameters
and previous expected values of $y$.

- Using your answer from Part (a), show that $\rho_1$ measures how the predicted
deviation of $y_t$ from its mean
changes with the deviation of $y_{t-1}$ from its mean, holding fixed the
deviation of $y_{t-2}$ from its
mean.

# Question #2

Suppose $y_t$ follows a random
walk with drift $\alpha$ and
independent and identically distributed mean-zero disturbances $\varepsilon_t$ with $\mathrm{Var}(\varepsilon_t)=\sigma^2$.
Assume the initial value $y_0$ is
fixed.

- Write down the time-series model for $y_t$.

- In an AR(1) model, the half-life of a shock is the value of $h$ satisfying

$$
\rho^h = 0.5
$$

What is the half-life of a shock in a random walk with drift? What
does this imply about the effect of a shock on future values of $y_t$?

- Express $y_t$ in terms of
$y_0$, the drift parameter $\alpha$, and the disturbances $\varepsilon_1,\ldots,\varepsilon_t$.

- Using your expression from Part (c), explain why a random walk
with drift is not covariance stationary even if $\alpha=0$. Derive expressions for the mean
and variance of $y_t$ to support your
answer.

# Question #3

Consider the time-series regression model

$$
\mathrm{sales}_t
= \alpha + \beta \mathrm{stock}_t + \varepsilon_t
$$

where $\mathrm{sales}_t$
represents ice cream sales and $\mathrm{stock}_t$ represents stock market
prices.

- Explain how a spurious regression could arise in this model. Why
might the OLS estimate of $\beta$ be
statistically significant even if there is no meaningful relationship
between ice cream sales and stock market prices?

- Suppose we separately regress each variable on a constant and a
linear time trend $t$. Define the
detrended values as

$$
\widetilde{\mathrm{sales}}_t
=
\mathrm{sales}_t
-
\widehat{\mathrm{sales}}_t,
\qquad
\widehat{\mathrm{sales}}_t
=
\hat{\gamma}_0+\hat{\gamma}_1 t,
$$

and similarly for $\mathrm{stock}_t$.

Show that the OLS estimate of $\delta_1$ in the regression

$$
\widetilde{\mathrm{sales}}_t
=
\delta_0
+
\delta_1\widetilde{\mathrm{stock}}_t
+
v_t
$$

is identical to the OLS estimate of $\beta$ when a linear time trend is
included in the original regression:

$$
\mathrm{sales}_t
=
\alpha
+
\beta\mathrm{stock}_t
+
\kappa t
+
\varepsilon_t.
$$

- Does including a linear time trend necessarily eliminate the problem
of spurious regression? Explain why or why not.
