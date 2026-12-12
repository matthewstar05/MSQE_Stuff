"""
ECON 5015: Trees and Forests Assignment
Matthew Suban
@matthewsuban
"""

import numpy as np
import pandas as pd
from sklearn.tree import DecisionTreeRegressor
from sklearn.ensemble import RandomForestRegressor
from sklearn.model_selection import GridSearchCV, KFold, cross_val_score

boston = pd.read_csv("http://ashafran.github.io/boston.csv")
y = boston["MEDV"]
X = boston.drop(columns="MEDV")

kf = KFold(n_splits=10, shuffle=True, random_state=0)
mse = "neg_mean_squared_error"

# 0. big tree
big = DecisionTreeRegressor(criterion="squared_error", random_state=0)

# 1. small tree
param_grid = {"max_depth": [2, 3, 4, 5, None], "min_samples_leaf": [1, 2, 5, 10, 20]}
grid = GridSearchCV(big, param_grid, cv=kf, scoring=mse).fit(X, y)
depth = grid.best_params_["max_depth"]
leafsize = grid.best_params_["min_samples_leaf"]
small = grid.best_estimator_

# 2. pruned tree
ccp_alphas = big.cost_complexity_pruning_path(X, y).ccp_alphas
scores = []
for a in ccp_alphas:
    tree = DecisionTreeRegressor(criterion="squared_error", random_state=0, ccp_alpha=a)
    scores.append(np.mean(cross_val_score(tree, X, y, cv=kf, scoring=mse)))
alpha = ccp_alphas[np.argmax(scores)]
pruned = DecisionTreeRegressor(criterion="squared_error", random_state=0, ccp_alpha=alpha)

# 3. bagging
bag = RandomForestRegressor(n_estimators=100, random_state=0)

# 4. standard random forest
rf = RandomForestRegressor(n_estimators=100, max_features=1/3, random_state=0)

# 5. optimized random forest
param_grid = {"max_features": [3, 4, 5, 6, 7, 1.0]} # 1.0 is no limit, the integer 1 would be one feature
grid = GridSearchCV(bag, param_grid, cv=kf, scoring=mse).fit(X, y)
maxf = grid.best_params_["max_features"]
best_rf = grid.best_estimator_

models = [big, small, pruned, bag, rf, best_rf]
kfold = np.array([-np.mean(cross_val_score(m, X, y, cv=kf, scoring=mse)) for m in models])
best = np.argmin(kfold)
yhat = models[best].fit(X, y).predict(X)
