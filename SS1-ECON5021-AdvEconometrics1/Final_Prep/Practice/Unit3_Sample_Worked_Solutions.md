# ECON 5021: Worked solutions to "Unit 3 Data Analysis Sample v1"

Source: `Exercises/Unit 3 Data Analysis Sample v1.pdf` ("ECON 5021 Unit 3 Data Analysis SAMPLE",
exam ID 26121300001), posted in the Canvas Unit 3 module and downloaded by the sync on Dec 13, 2026.
The Dec 10 announcement says Part A is "Computer based 15 multiple choice questions (similar to 1-12
on the practice)". This sample has 15 questions.

> **The solutions below are mine, not the instructor's.** No official answer key was posted on Canvas.
> They were computed in R on this Mac (R 4.6.1, wooldridge 1.4.7, sandwich 3.1.3, fixest). FRED data
> were downloaded with the course's FRED key. Where my computed value does not match any listed
> option, I say so rather than guessing.

| Q | Answer | Computed value |
| --- | --- | --- |
| 1 | d. 0.1718 | $R^2 = 0.17176$ |
| 2 | d. 0.02087 | auxiliary $R^2 = 0.02087$ |
| 3 | e. reject at 0.1% | $LM = 193.54$, $p \approx 9\times 10^{-41}$ |
| 4 | e. None of the above | HC0 SE of $\hat\beta_2$ (age) $= 0.06617$ |
| 5 | c. 0.2131 | within $R^2 = 0.21306$ |
| 6 | c. 0.1433 | cluster SE for grant $= 0.14333$ |
| 7 | c. reject at 5%, not 1% | $t = -2.07$, $p = 0.0437$ |
| 8 | c. 0.4175 | $\hat\rho = 0.41751$ |
| 9 | e. None of the above | half-life $= 0.7936$ quarters |
| 10 | unresolved, most likely e or c | delta-method $t = -2.47$, $p = 0.013$ or $0.016$ |
| 11 | a. 2.973 | $\hat\alpha/(1-\hat\rho) = 2.9733$ |
| 12 | e. 8.394 | $10\hat\beta = 8.3941$ |
| 13 | e. None of the above | conventional $t = -2.651$ |
| 14 | c. 1 | residual ACF: lag 1 $= -0.089$, inside $\pm 0.1486$ |
| 15 | e. None of the above | HAC $t = -2.51$ (Newey-West default, prewhitened) |

## Questions 1-4: k401ksubs, heteroskedasticity

~~~r
library(wooldridge); library(sandwich); library(lmtest)
dat <- wooldridge::k401ksubs
m <- lm(nettfa ~ inc + age + male + e401k, data = dat)
summary(m)$r.squared                       # Q1
u2 <- resid(m)^2
aux <- lm(u2 ~ inc + age + male + e401k, data = dat)
summary(aux)$r.squared                     # Q2
nobs(aux) * summary(aux)$r.squared         # Q3 LM statistic
sqrt(vcovHC(m, type = "HC0")["age","age"]) # Q4
~~~

1. $R^2 = 0.1718$: **d**.
2. Regress $\hat u_i^2$ on the regressors. Auxiliary $R^2 = 0.02087$: **d**.
3. $LM = nR^2_{aux} = 193.54$ on 4 degrees of freedom, $p \approx 0$: reject at 0.1%: **e**.
4. HC0 standard error of the age coefficient: $0.06617$. None of 0.05963, 0.04605, 0.09690, 0.04050 matches; HC1-HC3 give about the same value, and the conventional SE is $0.05942$. So **e. None of the above**. Note that 0.05963 is close to the conventional SE, a likely trap if you forget the robust option.

## Questions 5-7: jtrain, firm fixed effects and clustered SE

~~~r
library(fixest)
j <- wooldridge::jtrain
fe <- feols(log(scrap) ~ d88 + d89 + grant + grant_1 + log(sales) + log(employ) | fcode, data = j)
r2(fe, "wr2")                                  # Q5
coeftable(fe, vcov = ~fcode)["grant", ]        # Q6, Q7
~~~

5. Within $R^2 = 0.2131$: **c**.
6. Firm-clustered SE for grant $= 0.1433$ (fixest default small-sample adjustment): **c**. Without the adjustment the SE is $0.1389$; counting fixed effects in the adjustment gives about $0.178$. If your exam output differs, check which package and adjustment it uses.
7. Coefficient $-0.2968$, $t = -2.07$, $p = 0.0437$: reject at 5% but not at 1%: **c**.

## Questions 8-11: AR(1) for real private fixed investment growth (FRED FPIC1)

~~~r
library(fredr)
inv <- fredr("FPIC1", observation_start = as.Date("2007-01-01"),
             observation_end = as.Date("2025-12-31"), units = "pca")
y <- inv$value; n <- length(y)
a <- lm(y[-1] ~ y[-n])
rho <- coef(a)[2]; alp <- coef(a)[1]
log(0.5)/log(rho)        # Q9 half-life
alp/(1 - rho)            # Q11 long-run mean
~~~

The sample has 76 quarters, 2007 Q1 through 2025 Q4.

8. $\hat\rho = 0.4175$, $\hat\alpha = 1.7319$: **c**.
9. Half-life $h = \ln 0.5/\ln 0.4175 = 0.7936$ quarters. The options are 1.1801, 0.9105, 0.9418, 1.0018, and none of the above. So **e. None of the above**.
10. Delta method: $\dfrac{dh}{d\rho} = \dfrac{-\ln 0.5}{\rho(\ln\rho)^2} = 2.176$, so $SE(\hat h) = 2.176 \times 0.1071 = 0.2331$. $t = (0.7936 - 1.37)/0.2331 = -2.47$, $p = 0.0134$ (normal) or $0.0157$ ($t_{72}$). That would be "reject at 5%, not at 1%" (c). But if the question expects the half-life from Q9 to be one of the listed values, the intended numbers differ from mine. Testing $H_0: \rho = 0.5^{1/1.37} = 0.6029$ directly gives $t = -1.73$, which rejects at 10% but not 5%. With no key, treat this one as **unresolved**; the most consistent choice given my computation is **e. None of the above**, or c if the delta-method test is intended.
11. Long-run mean $\hat\alpha/(1-\hat\rho) = 2.973$: **a**.

## Questions 12-15: housing starts and permits growth (FRED HOUST, PERMIT)

~~~r
library(fredr); library(dplyr)
# build dat as in the sample (starts, permits; 2012-05 to 2026-10; monthly, pc1)
m <- lm(starts ~ permits, data = dat)
10 * coef(m)[2]                                        # Q12
(coef(m)[2] - 1)/summary(m)$coefficients[2, 2]         # Q13 conventional
acf(resid(m))                                          # Q14
(coef(m)[2] - 1)/sqrt(vcovHAC(m)[2, 2])                # Q15 HAC
~~~

$n = 174$ months.

12. $\hat\beta = 0.8394$, so a 10-point increase goes with $8.394$ points: **e**.
13. Conventional SE $0.06057$; $t = (0.8394 - 1)/0.06057 = -2.651$. Not among $-3.504$, $-1.944$, $-1.643$, $-3.044$: **e. None of the above**.
14. Residual autocorrelations: lag 1 $= -0.089$, lag 2 $= 0.058$, ... The 95% band is $\pm 1.96/\sqrt{174} = \pm 0.1486$. Lag 1 is already inside, and it is the first positive lag: **c. 1**. (Lag 12 is $-0.445$, outside the band.)
15. HAC $t$ depends on the settings. Newey-West default (automatic lag 3.4, prewhitened): $-2.50$. Without prewhitening: about $-3.0$. HC0: $-2.47$. None equals $-3.254$, $-1.538$, $-1.660$ or $-2.387$: **e. None of the above** for the settings I tried.

## What this sample shows about Part A

- Questions 1-7 cover Lecture 13 material (heteroskedasticity, Breusch-Pagan, robust SE, fixed effects, clustered SE). Questions 8-15 cover time series (AR(1), half-life, long-run mean, residual ACF, HAC). So Part A, the Unit 3 part, includes the Lecture 13 extensions of the LRM.
- Expect "None of the above" to be the correct choice sometimes, and check the exact SE variant asked for (HC0 vs conventional, cluster adjustment).

