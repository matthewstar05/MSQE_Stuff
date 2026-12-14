# ECON 5015 Final Study Guide

Computing and Machine Learning for Economics, Fall 2026 (Aric Shafran).

**Final:** Thursday, December 17, 1:00-3:30 PM (syllabus). The final is 35% of the grade.

This guide is built from the course files in this repo: the 2024 practice final and its solutions,
the lecture slides and notes, the homework prompts, and your homework scripts. Canvas was checked directly on Dec 13: the course has no announcements, and no final exam
details beyond the syllabus were posted (see
[Announcements/announcements.md](Announcements/announcements.md)).

## What the final is likely to cover

| Signal | Source |
| --- | --- |
| Functions, loops, conditionals, complexity O(), dictionaries, Newton-Raphson, tracing code and mutability, ML method choice, model selection reasoning, k-means drawback, SQL on Northwind | 2024 practice final |
| "some question regarding json/beautifulsoup"; "no scikitlearn memorization, but 3/5 are aspects of model selection (which one would be best?)"; "no ridge/lasso" ... "could have ridge/lasso (understand differences, and why use over linear regression?)"; "writing SQL queries as part of the final (2 queries)"; "schema will be the same as on the practice exam"; "slightly more ML than the previous classes" | Resources/finalinfo.md (local notes, unofficial) |
| Weeks 9-15: API/XML, JSON and web scraping, databases and SQL, statistical learning and model selection, cross validation, decision trees, clustering | Syllabus outline |

The practice final also includes material from before the midterm (functions, complexity,
dictionaries, optimization, tracing). The syllabus says the instructor will "clearly define the
material you will be responsible for" before each exam, but that definition was not available
here. Prepare both the pre-midterm Python skills and the post-midterm topics.

---

## 1. Python building blocks the practice final tests

**Review files:** `In_Class_Notebooks/Functions (2025).ipynb`, `Looping (2026).ipynb`,
`Mutability (2025).ipynb`, `Dictionaries (2026).ipynb`, `Lecture_Notes/Conditional Execution.pptx`,
`Homeworks/Homework5/Algorithmic_Efficiency/`.

### Functions and loops without built-ins
The practice final says "Do not use any built-in functions (range and len are ok)". Practice
writing loops by hand. From the practice final solutions:

~~~python
def f(x):                      # sum of squared elements
    s = 0
    for v in x:
        s = s + v**2
    return s                   # O(n)

def absolutev(x):
    if x < 0:
        return -x
    return x

def swap(x, i, j):             # modifies the list in place, returns None
    temp = x[i]
    x[i] = x[j]
    x[j] = temp                # O(1): the work does not depend on n
~~~

### Big-O
- A single loop over $n$ elements is $O(n)$. Nested loops over $n$ elements are $O(n^2)$.
- Constant-time operations such as indexing, swapping two elements, or a dictionary lookup are $O(1)$.
- From the practice final solutions: a dictionary lookup is $O(1)$, while searching an array for a name is $O(n)$.

### Dictionaries
Build a lookup table from two parallel lists (practice final solution):

~~~python
d = {}
for i in range(len(names)):
    d[names[i]] = ages[i]
d["Cooper"]
~~~

### Scope and mutability (tracing questions)
- Parameters are local. Changing `y` or `z` inside a function does not change the global variables with the same names. In practice final 4(a), the call is `y = f(1, y) + z`. Inside `f`, `y=1` and `z=4`, so `y>z` is false. Then `y=y+4=5` and `z=z*2=8`, and the function returns `5*8=40`. `z = z+4` comes after the `return`, so it never runs. The global `z` is still 2, and the global `y` becomes `40+2=42`.
- Lists are mutable. `r = x` makes `r` refer to the **same** list, so modifying `r[i]` also modifies `x`. In practice final 4(b), `f` builds cumulative sums in place: `z` and `y` both become `[1, 3, 6, 10]`, while `x` stays 0.
- Tracing checklist: write down each variable's value line by line, mark which names are local, and check whether a `return` skips later lines. Check whether two names point to the same list.

### Newton-Raphson
Practice final statement: start with a guess $x$ and repeat $x \leftarrow x - f'(x)/f''(x)$ until $|f'(x)| < p$.
Your HW5 implementation (`Homeworks/Homework5/opt.py`) uses the same stopping rule, with the
multivariate version $x \leftarrow x - H^{-1} g$:

~~~python
def newton(x, e, f1, f2):
    x = np.array(x, dtype=float)
    iters = 0
    while (np.linalg.norm(f1(x)) > e):   # stop once the gradient is close to 0
        x = x - np.linalg.inv(f2(x)) @ f1(x)
        iters = iters + 1
    return (x, iters)
~~~

**Pitfall:** the posted practice final solution writes `while absolutev(f1(x)) < p:`. That is the
opposite of the stopping rule in the problem statement ("Repeat until |f'(x)|<p"), and your HW5
code uses `>`. Use `while absolutev(f1(x)) >= p:` (keep going while the derivative is not yet small).

---

## 2. Data collection: APIs, JSON, XML, web scraping

**Review files:** `In_Class_Notebooks/Data Import (JSON) 2022.ipynb`,
`In_Class_Notebooks/Data Import (XML) 2025.ipynb`,
`Homeworks/Homework9_WorldBankAPI/` (prompt and your `jsonimport.py`).

The local notes say "some question regarding json/beautifulsoup". No BeautifulSoup notebook is in
the repo, so review how HTML parsing was covered in class if you have notes on it.

Key JSON/API pattern from your HW9 solution:

~~~python
import requests, pandas as pd

def jsonimport(code, year):
    url = "https://api.worldbank.org/v2/country/all/indicator/" + code + "?format=json&date=" + str(year)
    output = requests.get(url).json()
    pages = output[0]["pages"]        # the first element holds metadata, including page count
    df = pd.DataFrame()
    for p in range(1, pages + 1):
        if p > 1:
            output = requests.get(url + "&page=" + str(p)).json()
        for row in output[1]:         # the second element is the list of records
            row = dict(row)
            row["indicator"] = row["indicator"]["id"]   # nested dict: keep the id
            row["country"] = row["country"]["id"]
            df = pd.concat([df, pd.DataFrame(row, index=pd.Index([0]))], ignore_index=True)
    return df
~~~

Things to know:
- `requests.get(url).json()` turns a JSON response into Python lists and dictionaries.
- The World Bank JSON is a list of two elements: `[metadata, records]`.
- Convert numbers to strings with `str()` before joining them with `+`.
- Loop over pages so that every page is imported.

---

## 3. Data wrangling with pandas

**Review files:** `In_Class_Notebooks/Pandas (2026).ipynb`, `Scripts/datawrangling.py`,
`Homeworks/Homework8_DataWrangling/`.

- Combine many files with a loop and `pd.concat([...], ignore_index=True)`.
- Aggregate with `groupby`: `full_data.groupby("Year")[totals].sum()` gives one row per year, indexed by year (HW8 solution).

---

## 4. Relational databases and SQL

**Review files:** `Lecture_Notes/Databases 2024.pptx`, `Homeworks/Homework10_DatabasesSQL/`
(`SQL Assignment 2026.docx`, `SQL HW Assignment 2026.docx`, `db_2025.py`, `db_chinook_schema.pdf`,
`northwind.db`), and practice final question 6.

The local notes say there will be **2 SQL queries**, and the **schema will be the same as on the
practice exam**. The practice exam uses **Northwind**.

### Northwind tables and keys (from the repo's northwind.db)
| Table | Key columns |
| --- | --- |
| Supplier | Id, CompanyName, ContactName, ..., City, Country |
| Product | Id, ProductName, SupplierId, CategoryId, UnitPrice, ... |
| OrderDetail | Id, OrderId, ProductId, UnitPrice, Quantity, Discount |
| Orders | Id, CustomerId, EmployeeId, OrderDate, ShipCity, ShipCountry, ... |
| Customer | Id, CompanyName, ..., City, Country |
| Category, Employee, Shipper | ... |

The key column is `Id`, not `SupplierId`. Join with `Product.SupplierId = Supplier.Id`,
`OrderDetail.ProductId = Product.Id` and `OrderDetail.OrderId = Orders.Id`. The posted practice
final solutions write `Suppliers`, `Products` and `OrderDetails` with `using (ProductId)`. Check the
real names with `select name from sqlite_master where type='table';` and `pragma table_info(...)`.

### Query patterns
~~~sql
-- filter
select * from Supplier where Country = 'Japan';

-- join + aggregate per group
select p.ProductName, sum(od.Quantity) as quantity
from OrderDetail od join Product p on p.Id = od.ProductId
group by p.Id;

-- "the supplier of the best-selling product": aggregate in a subquery, then order and limit
select s.*
from (select p.SupplierId, p.Id as pid, sum(od.Quantity) as quantity
      from OrderDetail od join Product p on p.Id = od.ProductId
      group by p.Id) t
join Supplier s on s.Id = t.SupplierId
order by t.quantity desc
limit 1;

-- filter groups with HAVING (not WHERE)
select State, count(Id) from Customer where Country = 'USA' group by State having count(Id) > 1;

-- self-join: albums with a track under 1 minute AND a track over 5 minutes
select distinct AlbumId from Track as T1 join Track as T2 using (AlbumId)
where T1.Milliseconds < 60000 and T2.Milliseconds > 360000;
~~~

### SQL checklist
- `WHERE` filters rows before grouping. `HAVING` filters groups after `GROUP BY`.
- Include every non-aggregated selected column in `GROUP BY`, or group by the key.
- Use a self-join when one row must satisfy condition A and another row of the same group must satisfy condition B. With OR, a single `WHERE ... or ...` is enough.
- `distinct` removes duplicates created by joins.
- Nested query: put the inner `select` in parentheses in `FROM` or in a comparison.
- Python side: `con = sqlite3.connect("northwind.db")`, then `pd.read_sql_query(sql, con)`.

---

## 5. Statistical learning and model selection

**Review files:** `Lecture_Notes/Introduction to Statistical Learning 2026.pptx`,
`Lecture_Notes/model_selection_2020.pdf`, `Homeworks/Model_Selection/` (both assignments,
`Model_Selection_Summary.pdf`, your scripts).

### Concepts
- **Supervised vs unsupervised:** supervised methods use observed $y$; unsupervised methods (clustering) have only $x$.
- **Regression vs classification:** regression predicts a continuous $y$; classification predicts a discrete class.
- **Econometrics vs ML:** econometrics focuses on inference and causal effects; ML focuses on prediction.

### Why training fit is not enough
- Adding parameters can never make the training MSE increase, or the log likelihood decrease. Choosing by training fit therefore favors the most flexible model, which can overfit (practice final 5(b)).
- Adjustments for the number of parameters (smaller is better, with $k$ = number of parameters):
  $$\text{AIC} = -2\,\text{LL} + 2k, \qquad \text{BIC} = -2\,\text{LL} + k\log n$$
  For linear regression with normal errors: $\text{AIC} = n\log(\text{MSE}) + 2k$ and $\text{BIC} = n\log(\text{MSE}) + k\log n$.
  In the model selection assignment the BIC formula is $\text{BIC} = n\log(\text{MSE}) + \log(n)\,p$, where $p$ counts the predictors **including the intercept**.
  BIC penalizes extra parameters more than AIC when $n \ge 8$, because $\log n > 2$.
- **Likelihood ratio test** (nested models only): $-2\log(L_{\text{simple}}/L_{\text{general}}) = 2(\text{LL}_g - \text{LL}_s) \sim \chi^2$ with degrees of freedom equal to the difference in the number of parameters.

### Cross validation
- **Validation set:** split into training and test, fit on training, evaluate on test.
- **Leave-one-out (LOOCV):** each observation is the test set once. There are $n$ fits.
- **k-fold:** split into $k$ folds, and each fold serves as the test set once.
- Choose the model with the lowest CV test MSE (or the highest accuracy for classification).

### Log-linear models
If the model predicts $\log y$, convert back with `np.exp(y_pred)` before computing MSE against
the original $y$. Use `cross_val_predict` so you get predictions that can be transformed
(model selection assignment).

### Stepwise selection
Forward stepwise (from the slides and the linear model selection assignment):
1. Start with the intercept-only model $M_0$.
2. For $k = 1, \dots, p$, add the predictor that gives the lowest **training** MSE among the models with one more predictor. This gives $M_k$.
3. Choose among $M_0, \dots, M_p$ using **cross validation** (or BIC/AIC), not training MSE.

Backward stepwise starts from the full model and removes predictors one at a time.

### The six Boston models (used in four assignments)
0. linear, 13 predictors. 1. + all interactions. 2. + interactions and quadratic terms.
3-5. the same three sets with $\log(\text{MEDV})$ as the target.
`PolynomialFeatures(degree=2, include_bias=False, interaction_only=True)` gives interactions only.

---

## 6. Penalized regression: ridge and lasso

**Review files:** `Lecture_Notes/penalized_regression_2026.pdf`, `Scripts/penalized_regression_2026.py`,
`Homeworks/Ridge/`.

The local notes say "no ridge/lasso" but also "understand differences, and why use over linear
regression". Know the concepts.

| | Ridge | Lasso |
| --- | --- | --- |
| Objective | $\text{RSS} + \alpha \sum_{j=1}^p \beta_j^2$ | $\text{RSS} + \alpha \sum_{j=1}^p |\beta_j|$ |
| Coefficients | shrunk toward 0, not set to 0 | can be shrunk exactly to 0 (does subset selection) |
| Interpretability | keeps all predictors | fewer predictors, easier to interpret |

- **Why shrink:** bias-variance tradeoff. Shrinking adds a little bias but can reduce variance a lot, which improves prediction.
- **When useful:** many predictors relative to $n$, or multicollinearity.
- $\alpha = 0$ gives OLS. As $\alpha \to \infty$, the coefficients go to 0.
- **Standardize predictors** (mean 0, SD 1) because the penalty depends on scale. In sklearn, use `StandardScaler` inside a `Pipeline` so that scaling is fit on the training fold only.
- **Choose $\alpha$** by cross validation, for example `GridSearchCV`. The ridge assignment uses `10**np.linspace(-2, 2, 20)` with LOOCV.
- Which of ridge or lasso predicts better depends on the situation. Use CV to compare them.

---

## 7. Decision trees, bagging, random forests

**Review files:** `In_Class_Notebooks/Decision Trees.ipynb`, `Lecture_Notes/classification_trees.pdf`,
`Lecture_Notes/random_forests_2026.pdf`, `Scripts/classificationdecisiontree_2026.py`,
`Scripts/randomforest_2026.py`, `Homeworks/Trees_Forests/`.

### Regression trees vs classification trees
| | Regression tree | Classification tree |
| --- | --- | --- |
| $y$ | continuous | discrete classes |
| Split criterion | MSE | Gini (node purity) |
| Leaf prediction | mean of $y$ in the leaf | most common class (mode) |
| CV metric | test MSE | test-set accuracy |

### Gini
$$\text{Gini} = \sum_m \theta_m \sum_k p_{mk}(1 - p_{mk})$$
$\theta_m$ is the share of observations in child region $m$, and $p_{mk}$ is the share of class $k$ in region $m$.
Lower is purer. The minimum is 0 (pure leaves). The maximum is $1 - 1/K$ for $K$ classes.
Example from the slides: equal-sized children that are 90-10 and 20-80 give
$0.5 \cdot 2(0.9)(0.1) + 0.5 \cdot 2(0.2)(0.8) = 0.25$.

### Building and limiting trees
- Recursive binary splitting: at each node, try every predictor and threshold, and pick the split with the best criterion.
- Trees overfit. Limit them with `max_depth`, `min_samples_leaf`, or cost-complexity pruning (`ccp_alpha`). Pick these by CV or `GridSearchCV`.

### Bagging and random forests
- **Bagging:** draw $B$ bootstrap samples (size $n$, with replacement), fit a tree on each, and combine them: average for regression, majority vote for classification. This reduces variance.
- **Random forest:** like bagging, but each split considers only a random subset of $m < M$ predictors. This makes the trees less correlated. Common choices: $m = \sqrt{M}$ (classification) and $m = M/3$ (regression). If $m = M$, the forest is the same as bagging.
- **Feature importance:** the total reduction in MSE or Gini from splits on a feature. It helps interpret a forest, which otherwise loses the visual tree.
- sklearn: `DecisionTreeRegressor`, `RandomForestRegressor(n_estimators=100, max_features=1/3)`. In the trees assignment, `max_features=1.0` means no limit.

---

## 8. Choosing a method (model selection "which one would be best?")

Use the outcome type and the goal:
- **Continuous $y$, prediction:** linear regression (possibly with interactions or polynomials), ridge/lasso when variance is high, regression trees, random forests.
- **Discrete $y$ (classification):** classification tree or random forest classifier (logit/probit are mentioned in the ISL slides). In practice final 5(a), predicting "has a job" (yes/no) calls for a **decision tree classifier**, because $y$ is discrete. Linear regression and random forest *regression* are for continuous $y$, and k-means is unsupervised.
- **No $y$ (grouping):** k-means clustering.
- **Compare candidates** with CV test MSE or accuracy, or with BIC/AIC, not training fit.

### k-means drawbacks (practice final 5(c) solution)
- You must choose the number of clusters $K$ in advance.
- Euclidean distance is not the best distance measure for some problems.

---

## 9. Common pitfalls

- Loop conditions that are reversed (see the Newton-Raphson note above).
- Forgetting that `r = x` aliases a list.
- Using training MSE or $R^2$ to pick among models of different sizes.
- Comparing log-linear and linear models without converting predictions back with `exp`.
- Counting the intercept in $p$ for BIC as the assignment specifies.
- Using `WHERE` instead of `HAVING` for group conditions.
- Wrong Northwind column names (`Id` vs `SupplierId`).
- Calling a regression method for a classification problem.

## 10. Suggested review order

1. Redo the 2024 practice final (`Practice_Exams/practice_final_2024.docx`) without looking at the solutions, then check against `practice_final_2024_solutions.docx`.
2. Do the self-made practice set in `Practice/`.
3. SQL: redo the Northwind assignment queries and the Chinook in-class queries.
4. ML: model selection slides, penalized regression, classification trees, random forests, and the four ML homework scripts.
5. JSON: your `jsonimport.py` and the JSON notebook.

