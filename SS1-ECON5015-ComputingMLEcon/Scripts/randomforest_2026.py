# -*- coding: utf-8 -*-
"""
Created on Tue Nov 17 09:55:06 2020

@author: aric
"""

import pandas as pd
import numpy as np
from sklearn.tree import DecisionTreeRegressor
from sklearn.model_selection import cross_val_score
from sklearn.model_selection import LeaveOneOut
from sklearn.model_selection import KFold
from sklearn.model_selection import GridSearchCV
from sklearn.ensemble import RandomForestRegressor
from sklearn.ensemble import BaggingRegressor
from sklearn.linear_model import LinearRegression



Hitters=pd.read_csv("Hitters.csv")

y=Hitters.Salary
Hitters.League=Hitters.League=="N"
Hitters.Division=Hitters.Division=="W"
Hitters.NewLeague=Hitters.NewLeague=="N"
X=Hitters.iloc[:,np.append(np.arange(1,19),20)]


#The best tree from the Decision Tree lecture
param_grid = {'max_depth': [2, 3, 4, 5, None],'min_samples_leaf': [1, 5, 10, 20]}
grid = GridSearchCV(DecisionTreeRegressor(criterion="squared_error",random_state=0), param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='neg_mean_squared_error')
grid.fit(X,y)
depth=grid.best_params_["max_depth"]
leafsize=grid.best_params_["min_samples_leaf"]

besttree=DecisionTreeRegressor(criterion="squared_error",max_depth=depth,min_samples_leaf=leafsize,random_state=0)
a_besttree=np.mean(cross_val_score(besttree,X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))

#Bagging
B=100
n=len(y)
#set random seed
np.random.default_rng(30)
models=np.array([])
for i in range(B):
    b=np.random.choice(np.arange(0,n),n)
    Xb=X.iloc[b,:]
    yb=y[b]
    tmodel=DecisionTreeRegressor(criterion="squared_error",random_state=0)
    tmodel.fit(Xb,yb)
    models=np.append(models,tmodel)

#generate predictions by taking average of predictions of all trees in the forest
yhat=np.empty((n,B))
for i in range(B):
    yhat[:,i]=models[i].predict(X)
yhat_final=np.mean(yhat,axis=1)    

#To use CV to evaluate bagging model
yhat=np.zeros(n)
for i in range(n):
    train = np.delete(np.arange(n),i)
    Xtrain=X.iloc[train,:]
    ytrain=y[train]
    np.random.default_rng(30)
    yhats=np.zeros(B)
    for j in range(B):
        b=np.random.choice(np.arange(0,n-1),n-1)
        Xb=Xtrain.iloc[b,:]
        yb=ytrain.iloc[b]
        tmodel=DecisionTreeRegressor(criterion="squared_error",random_state=0)
        tmodel.fit(Xb,yb)
        yhats[j]=tmodel.predict(X.iloc[[i]])[0]
    yhat[i]=np.mean(yhats)

testmse=np.mean((y-yhat)**2)    

tmodel=DecisionTreeRegressor(criterion="squared_error",random_state=0)
testmse_sk=np.mean(cross_val_score(BaggingRegressor(tmodel,n_estimators=100,random_state=30),X,y,scoring="neg_mean_squared_error",cv=LeaveOneOut()))

bag=BaggingRegressor(tmodel,n_estimators=100,random_state=0)
a_bag=np.mean(cross_val_score(bag,X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))

bag.fit(X,y)
bag.estimators_

#Random Forest, default is to set max_features=1, which is equivalent to bagging
rfbag = RandomForestRegressor(n_estimators=100,random_state=0)
rfbag.fit(X,y)
a_rfbag=np.mean(cross_val_score(rfbag,X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))

param_grid = {'max_depth': [3,4, 5, None],'min_samples_leaf': [1, 5, 10, 20]}
grid = GridSearchCV(rfbag, param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='neg_mean_squared_error')
grid.fit(X,y)
depth=grid.best_params_["max_depth"]
leafsize=grid.best_params_["min_samples_leaf"] 

#Random forest, standard max_features=M/3
rf = RandomForestRegressor(n_estimators=100,max_features=1/3,random_state=0)
a_rf=np.mean(cross_val_score(rf,X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))

param_grid = {'max_features': [0.2,1/3,0.5,0.75,1,"sqrt"],'max_depth': [4, 5, None],'min_samples_leaf': [1, 2, 5]}
grid = GridSearchCV(rfbag, param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='neg_mean_squared_error')
grid.fit(X,y)
maxf=grid.best_params_["max_features"]
depth=grid.best_params_["max_depth"]
leafsize=grid.best_params_["min_samples_leaf"] 

param_grid = {'max_features': [3,4,5,6,7,8]}
grid = GridSearchCV(rfbag, param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='neg_mean_squared_error')
grid.fit(X,y)
maxf=grid.best_params_["max_features"]

bestrf=RandomForestRegressor(n_estimators=100,max_features=maxf,random_state=0)
a_bestrf=np.mean(cross_val_score(bestrf,X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))

bestrf.fit(X,y)
bestrf.feature_importances_
bestrf.estimators_

#comparison to OLS
a_ols=np.mean(cross_val_score(LinearRegression(),X,y,scoring="neg_mean_squared_error",cv=KFold(10,shuffle=True,random_state=0)))


