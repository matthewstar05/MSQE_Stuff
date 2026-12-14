# ECON 5015 Practice Solutions (self-made practice)

> Solutions to the self-made problems in [Practice_Problems.md](Practice_Problems.md). Code was
> checked by running it where possible. SQL was run against the repo's `northwind.db`.

## Part A

**A1.**
~~~python
def count_above(x, t):
    c = 0
    for v in x:
        if v > t:
            c = c + 1
    return c
~~~
Complexity $O(n)$: one pass over the list.

**A2.**
~~~python
def reverse_in_place(x):
    i = 0
    j = len(x) - 1
    while i < j:
        temp = x[i]
        x[i] = x[j]
        x[j] = temp
        i = i + 1
        j = j - 1
~~~
Complexity $O(n)$: about $n/2$ swaps.

**A3.**
~~~python
counts = {}
for w in words:
    if w in counts:
        counts[w] = counts[w] + 1
    else:
        counts[w] = 1
counts["data"]
~~~
A dictionary lookup is $O(1)$, while scanning the list for each word is $O(n)$.

**A4.** `b = a` makes `b` the same list as `a`, so `b[0] = 10` changes `a`. `c = a[:]` is a copy, so
`c[1] = 20` does not change `a`. Inside `g`, `lst = lst + [99]` creates a **new** list, so `a` is not
changed. Result: `a = [10, 1, 2]`, `b = [10, 1, 2]`, `c = [3, 20, 2]`, `d = [10, 1, 2, 99]`.

**A5.** `h(3)`: 3 is not greater than 5, so `x` becomes 6 and it returns `h(6) + 1`. `h(6)` returns 6.
So `y = 7`. The global `x` is unchanged: `x = 3`.

## Part B

**B1.**
~~~python
def newton_min(x, p, f1, f2):
    while absolutev(f1(x)) >= p:
        x = x - f1(x) / f2(x)
    return x
~~~
The update is the same as for maximization in the practice final. At a minimum the second
derivative is positive, so the step moves toward the minimum. The loop continues while the
derivative is not yet small.

**B2.** Newton-Raphson follows local derivative information, so with several local optima the
result depends on the starting value. Try several starting values, or compare with a grid search
over the domain (HW5 `gridsearch`), to check for a global optimum.

## Part C

**C1.** `output[0]` is metadata (including `"pages"`, the number of pages). `output[1]` is the list of
data records.

**C2.**
~~~python
import requests
def country_values(code, year):
    url = "https://api.worldbank.org/v2/country/all/indicator/" + code + "?format=json&date=" + str(year)
    output = requests.get(url).json()
    d = {}
    for row in output[1]:
        d[row["countryiso3code"]] = row["value"]
    return d
~~~

## Part D

**D1.**
~~~sql
select ProductName, UnitPrice from Product where UnitPrice > 50 order by UnitPrice desc;
~~~

**D2.**
~~~sql
select c.CategoryName, count(p.Id) as n
from Product p join Category c on c.Id = p.CategoryId
group by c.Id
having count(p.Id) > 10
order by n desc;
~~~

**D3.**
~~~sql
select cu.CompanyName, sum(od.Quantity) as total_quantity
from Customer cu
join Orders o on o.CustomerId = cu.Id
join OrderDetail od on od.OrderId = o.Id
group by cu.Id;
~~~

**D4.**
~~~sql
select cu.*
from (select o.CustomerId as cid, sum(od.Quantity) as total_quantity
      from Orders o join OrderDetail od on od.OrderId = o.Id
      group by o.CustomerId) t
join Customer cu on cu.Id = t.cid
order by t.total_quantity desc
limit 1;
~~~
Checked on `northwind.db`: the result is Customer Id `LAMAI`, "La maison d'Asie", with total
quantity 212376.

## Part E

**E1.** A classification tree (or another classifier). The outcome is discrete (fail yes/no).
Linear regression is for continuous outcomes. k-means is unsupervised and does not use the outcome.

**E2.** $\text{BIC}_A = 200(2.4849) + 5.2983 \cdot 5 \approx 496.98 + 26.49 = 523.47$.
$\text{BIC}_B = 200(2.1972) + 5.2983 \cdot 40 \approx 439.45 + 211.93 = 651.38$.
BIC selects **Model A**. B fits the training data better, but its extra 35 parameters are penalized.

**E3.** LOOCV uses each observation once as the test set, so it fits the model $n$ times. 10-fold CV
splits the data into 10 parts and fits 10 times, each time testing on one fold. LOOCV is more
expensive. k-fold results depend on the random split, so the assignments fix `random_state`.

**E4.** Start with $M_0$ (intercept only). For each $k$, add the one predictor that lowers the
**training** MSE the most, giving $M_k$. Then choose among $M_0, \dots, M_p$ by cross-validation
(or BIC/AIC). Training MSE picks the best model of each size. CV picks the size.

**E5.** With interactions and squares there are many predictors, and many of them are correlated
(multicollinearity), so OLS estimates have high variance. Ridge shrinks the coefficients, which
trades a little bias for a large variance reduction (bias-variance tradeoff). Choose $\alpha$ by
cross validation (for example `GridSearchCV`), with predictors standardized inside a pipeline.

**E6.** Lasso. It uses the penalty $\alpha\sum|\beta_j|$, while ridge uses $\alpha\sum\beta_j^2$. Setting
some coefficients to zero removes predictors, which makes the model easier to interpret. Neither is
always better for prediction.

**E7.** $\text{Gini} = 0.5(0.8\cdot0.2 + 0.2\cdot0.8) + 0.5(0.3\cdot0.7 + 0.7\cdot0.3) = 0.5(0.32) + 0.5(0.42) = 0.37$.
The left leaf predicts class 0 and the right leaf predicts class 1 (the modal class).

**E8.** A single tree overfits. Bagging averages many trees fit on bootstrap samples, which reduces
variance. A random forest also restricts each split to a random subset of `max_features`
predictors, which makes the trees less correlated and reduces overfitting further. If
`max_features` includes all predictors, the random forest is the same as bagging.

**E9.** You must choose $K$ in advance. Euclidean distance may not be the right distance for some
problems. (From the practice final solutions.)

**E10.** The model predicts $\log y$, but MSE must compare predictions of $y$ with the observed $y$.
Convert with `np.exp(y_pred)` first. Otherwise log-linear models cannot be compared fairly with
linear models.

