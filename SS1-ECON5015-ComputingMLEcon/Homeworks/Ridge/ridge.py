"""
ECON 5015: Ridge Regression Assignment
Matthew Suban
@matthewsuban
"""

import numpy as np
import pandas as pd
from sklearn.linear_model import Ridge
from sklearn.preprocessing import PolynomialFeatures, StandardScaler
from sklearn.pipeline import Pipeline
from sklearn.model_selection import GridSearchCV, LeaveOneOut, cross_val_predict

boston = pd.read_csv("http://ashafran.github.io/boston.csv")
y = boston["MEDV"]
X = boston.drop(columns="MEDV")

X1 = X
X2 = PolynomialFeatures(degree=2, include_bias=False, interaction_only=True).fit_transform(X)
X3 = PolynomialFeatures(degree=2, include_bias=False).fit_transform(X)

pipe = Pipeline([("scale", StandardScaler()), ("ridge", Ridge())])
param_grid = {"ridge__alpha": 10**np.linspace(-2, 2, 20)}

alphas = []
mse = []
for log in [False, True]:
    for Xm in [X1, X2, X3]:
        target = y
        if log:
            target = np.log(y)

        # best alpha
        grid = GridSearchCV(pipe, param_grid, cv=LeaveOneOut(), scoring="neg_mean_squared_error")
        grid.fit(Xm, target)
        alphas.append(grid.best_params_["ridge__alpha"])

        # test MSE
        y_cv = cross_val_predict(grid.best_estimator_, Xm, target, cv=LeaveOneOut())
        if log:
            y_cv = np.exp(y_cv)
        mse.append(np.mean((y_cv - y) ** 2))

alphas = np.array(alphas)
mse = np.array(mse)
best = np.argmin(mse)
