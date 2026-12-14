# Lecture 15 Persistence Short Answer Solutions

Source: Canvas page, ECON 5021, updated 2026-12-13T18:00:58Z.

# Question #1

Consider the AR(2) model

$$
y_t = \alpha + \rho_1 y_{t-1} + \rho_2 y_{t-2} + \varepsilon_t
$$

Assume the disturbances are independent with mean zero. Let $\mu_t = \mathrm{E}(y_t)$ denote the
unconditional mean of $y_t$.

- Derive an expression for $\mu_t$
in terms of the model parameters and previous expected values of $y$.

**Solution:**

See lecture notes.

- Using your answer from Part (a), show that $\rho_1$ measures how the predicted
deviation of $y_t$ from its mean
changes with the deviation of $y_{t-1}$ from its mean, holding fixed the
deviation of $y_{t-2}$ from its
mean.

**Solution:**

See lecture notes.

# Question #2

Suppose $y_t$ follows a random
walk with drift $\alpha$ and
independent and identically distributed mean-zero disturbances $\varepsilon_t$ with $\mathrm{Var}(\varepsilon_t)=\sigma^2$.
Assume the initial value $y_0$ is
fixed.

- Write down the time-series model for $y_t$.

**Solution:**

See lecture notes.

- In an AR(1) model, the half-life of a shock is the value of $h$ satisfying

$$
\rho^h = 0.5
$$

What is the half-life of a shock in a random walk with drift? What
does this imply about the effect of a shock on future values of $y_t$?

**Solution:**

See lecture notes.

- Express $y_t$ in terms of $y_0$, the drift parameter $\alpha$, and the disturbances $\varepsilon_1,\ldots,\varepsilon_t$.

**Solution:**

Since

$$
y_1 = \alpha + y_0 + \varepsilon_1
$$

and

$$
y_2 = \alpha + y_1 + \varepsilon_2
= y_0 + 2\alpha + \sum_{s=1}^2\varepsilon_s,
$$

we obtain

$$
y_t = y_0 + t\alpha + \sum_{s=1}^t\varepsilon_s.
$$

- Using your expression from Part (c), explain why a random walk with
drift is not covariance stationary even if $\alpha=0$. Derive expressions for the mean
and variance of $y_t$ to support your
answer.

**Solution:**

You need to show $$
\mathrm{E}(y_t)=y_0+t\alpha.
$$ and show $$
\mathrm{Var}(y_t)
=\mathrm{Var}\left(\sum_{s=1}^t\varepsilon_s\right)
=t\sigma^2.
$$ Explain how even if $\alpha=0$ these formulas show the process
is not covariance stationary.

# Question #3

Consider the time-series regression model

$$
\mathrm{phones}_t
= \alpha + \beta \mathrm{housing}_t + \varepsilon_t
$$

where $\mathrm{phones}_t$
represents the number of smartphone users and $\mathrm{housing}_t$ represents housing
prices.

- Explain how a spurious regression could arise in this model. Why
might the OLS estimate of $\beta$ be
statistically significant even if there is no meaningful relationship
between the number of smartphone users and housing prices?

**Solution:**

See lecture notes.

- Suppose we separately regress each variable on a constant and a
linear time trend $t$. Define the
detrended values as

$$
\widetilde{\mathrm{phones}}_t
=
\mathrm{phones}_t
-
\widehat{\mathrm{phones}}_t,
\qquad
\widehat{\mathrm{phones}}_t
=
\hat{\gamma}_0+\hat{\gamma}_1 t,
$$

and similarly for $\mathrm{housing}_t$.

Show that the OLS estimate of $\delta_1$ in the regression

$$
\widetilde{\mathrm{phones}}_t
=
\delta_0
+
\delta_1\widetilde{\mathrm{housing}}_t
+
v_t
$$

is identical to the OLS estimate of $\beta$ when a linear time trend is
included in the original regression:

$$
\mathrm{phones}_t
=
\alpha
+
\beta\mathrm{housing}_t
+
\kappa t
+
\varepsilon_t.
$$

**Solution:**

Write the regression model in matrix form:

$$
Y = \alpha\mathbf{1} + X\beta + \kappa t + \varepsilon,
$$

where $Y$ and $X$ are $T\times
1$ vectors, $\mathbf{1}$ is a
vector of ones, and $t=(1,2,\ldots,T)'$ is the time
trend.

Define the matrix containing the intercept and time trend:

$$
Z =
\begin{bmatrix}
1 & 1\\
1 & 2\\
\vdots & \vdots\\
1 & T
\end{bmatrix}.
$$

The residual maker is

$$
M_t = I_{T\times T}-Z(Z'Z)^{-1}Z'.
$$

Multiplying a vector by $M_t$
removes the variation explained by a constant and the linear time
trend.

Multiplying both sides of the regression model by $M_t$ gives

$$
\begin{aligned}
M_tY
&=M_t(\alpha\mathbf{1}+X\beta+\kappa t+\varepsilon)\\
&=M_t\mathbf{1}\alpha+M_tX\beta+M_tt\kappa+M_t\varepsilon\\
&=M_tX\beta+M_t\varepsilon,
\end{aligned}
$$

because $M_t\mathbf{1}=0$ and
$M_tt=0$.

Define the residualized variables:

$$
Y^*=M_tY,\qquad X^*=M_tX,\qquad \varepsilon^*=M_t\varepsilon.
$$

Here, $Y^*$ contains the residuals
from regressing $Y$ on a constant and
$t$, while $X^*$ contains the residuals from
regressing $X$ on a constant and
$t$. These correspond to the
detrended variables $\widetilde{\mathrm{phones}}_t$ and $\widetilde{\mathrm{housing}}_t$,
respectively.

The partialled-out model is therefore

$$
Y^*=X^*\beta+\varepsilon^*.
$$

By the partialling-out property of OLS, the slope coefficient from
regressing $Y^*$ on $X^*$ is identical to the coefficient on
$X$ in the original regression
controlling for the intercept and time trend. Thus,

$$
\hat{\delta}_1=\hat{\beta}.
$$

Therefore, including a linear time trend is equivalent to removing
the variation explained by that trend from both $Y$ and $X$, then regressing the remaining
variation in $Y$ on the remaining
variation in $X$.

- Does including a linear time trend necessarily eliminate the problem
of spurious regression? Explain why or why not.

**Solution:**

See lecture notes.
