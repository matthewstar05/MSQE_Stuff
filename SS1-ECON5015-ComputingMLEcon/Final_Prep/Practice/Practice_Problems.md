# ECON 5015 Practice Problems (self-made)

> **Self-made practice.** These problems were written for this prep folder. They are modeled on the
> 2024 practice final, the homework assignments, and the lecture notes. They are **not** from the
> instructor. Solutions are in [Practice_Solutions.md](Practice_Solutions.md).

For the SQL problems, use `Homeworks/Homework10_DatabasesSQL/northwind.db`. Its tables include
`Supplier`, `Product`, `OrderDetail`, `Orders`, `Customer` and `Category`, and each uses `Id` as its key.

---

## Part A. Python functions, complexity, dictionaries, tracing

**A1.** Write a function `count_above(x, t)` that takes a list of numbers `x` and a number `t` and
returns how many elements of `x` are strictly greater than `t`. Do not use built-in functions other
than `len` and `range`. Give its complexity in $O()$ notation in terms of $n = $ `len(x)`.

**A2.** Write a function `reverse_in_place(x)` that reverses a list in place and returns nothing.
You may use the idea of swapping. Give its complexity in $O()$ notation.

**A3.** You have a list `words`. Write a code fragment that builds a dictionary `counts` mapping each
distinct word to the number of times it appears. Then write an expression for the count of the word
`"data"`, assuming it appears. Why is a dictionary better than repeatedly scanning the list?

**A4.** Trace this code. What are `a`, `b` and `c` after it runs?

~~~python
a = [3, 1, 2]
b = a
c = a[:]
b[0] = 10
c[1] = 20

def g(lst):
    lst = lst + [99]
    return lst

d = g(a)
~~~

Also give `d`.

**A5.** Trace this code. What is `y` after it runs, and what is `x`?

~~~python
x = 3
def h(x):
    if x > 5:
        return x
    x = x * 2
    return h(x) + 1
y = h(x)
~~~

## Part B. Numerical optimization

**B1.** Write `newton_min(x, p, f1, f2)` that finds a **minimum** of a function using Newton-Raphson.
`f1` and `f2` return the first and second derivatives. Stop when the absolute value of the first
derivative is below `p`. Do not use built-in functions other than a helper `absolutev`.

**B2.** Explain in one or two sentences why Newton-Raphson can converge to a local rather than a
global optimum, and what you can do about it. (Relate this to grid search from HW5.)

## Part C. JSON / APIs

**C1.** A World Bank API response `output = requests.get(url).json()` is a list of two elements.
What is in each element? Which key tells you how many pages there are?

**C2.** Write a function `country_values(code, year)` that returns a dictionary mapping each
`countryiso3code` to `value` for one indicator and year, using only the first page of results.
Each record looks like
`{"indicator": {"id": ..., "value": ...}, "country": {"id": ..., "value": ...}, "countryiso3code": "AFE", "date": "2010", "value": 1628.77, ...}`.

## Part D. SQL (Northwind)

**D1.** Write a query that returns the `ProductName` and `UnitPrice` of all products with
`UnitPrice` above 50, sorted from most to least expensive.

**D2.** Write a query that returns each category's `CategoryName` and the number of products in
that category, only for categories with more than 10 products, with the largest categories first.

**D3.** Write a query that returns each customer's `CompanyName` and the total quantity they
ordered across all orders. (Hint: `Orders` links `Customer` to `OrderDetail`.)

**D4.** Write a query that returns all information about the customer who ordered the largest total
quantity.

## Part E. Machine learning concepts

**E1.** A city wants to predict whether a restaurant inspection will result in a "fail" (yes/no)
from features of the restaurant. Which is more appropriate: linear regression, a classification
tree, or k-means? Explain.

**E2.** Model A has 5 parameters and training MSE 12. Model B has 40 parameters and training MSE 9.
$n = 200$. Compute BIC for both using $\text{BIC} = n\log(\text{MSE}) + \log(n)\,k$, with $k$ the number
of parameters, and say which model BIC selects. ($\log 12 \approx 2.4849$, $\log 9 \approx 2.1972$, $\log 200 \approx 5.2983$.)

**E3.** Explain the difference between leave-one-out CV and 10-fold CV.

**E4.** Describe the forward stepwise selection algorithm, and say which criterion is used at each step.

**E5.** You want to predict house prices with 13 predictors plus all interactions and squares.
Why might ridge regression give better out-of-sample predictions than OLS? Explain how you would
choose $\alpha$.

**E6.** Ridge vs lasso: which one can set coefficients exactly to zero, and why does that matter?

**E7.** A classification tree split produces two child nodes of equal size. The left node is
80% class 0 and 20% class 1. The right node is 30% class 0 and 70% class 1. Compute the Gini value
of the split. What class would each leaf predict?

**E8.** Explain why a random forest can predict better than a single decision tree, and what the
`max_features` parameter controls. What happens when `max_features` includes all predictors?

**E9.** Give two drawbacks of k-means clustering.

**E10.** For a log-linear model fit to $\log y$, why must you transform predictions with `exp`
before computing test MSE against $y$?

