# -*- coding: utf-8 -*-
"""
Created on Tue Nov 17 09:55:06 2020

@author: aric
"""

import pandas as pd
import numpy as np
from sklearn import tree
from sklearn.tree import DecisionTreeClassifier
from sklearn.model_selection import cross_val_score
from sklearn.model_selection import KFold
from sklearn.model_selection import GridSearchCV


Hitters=pd.read_csv("Hitters.csv")

y_continuous=Hitters.Salary
Hitters.League=Hitters.League=="N"
Hitters.Division=Hitters.Division=="W"
Hitters.NewLeague=Hitters.NewLeague=="N"
X=Hitters.iloc[:,np.append(np.arange(1,19),20)]

#Suppose we didn't observe y_continous and only had a binary high/low
y=y_continuous>np.median(y_continuous)


tmodel=DecisionTreeClassifier(criterion="gini",max_depth=3,min_samples_leaf=10,random_state=0)
tmodel.fit(X,y)
t=tree.export_text(tmodel)
print(t)
tree.plot_tree(tmodel,feature_names=list(X.columns),class_names=["High","Low"], filled=True,fontsize=7,rounded=True,impurity=False)



#Note I use scoring="accuracy" here!
a_small=np.mean(cross_val_score(tmodel,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))


#cost complexity pruning
#start by building big tree (no limit on depth)
tmodel=DecisionTreeClassifier(criterion="gini",random_state=0)
tmodel.fit(X,y)
t=tree.export_text(tmodel)
print(t)
tree.plot_tree(tmodel,feature_names=list(X.columns),class_names=["High","Low"], filled=True)
a_big=np.mean(cross_val_score(tmodel,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))


#get the potential alphas using cost_complexity_pruning_path function
path = tmodel.cost_complexity_pruning_path(X, y)
ccp_alphas = path.ccp_alphas

#use 10-folds CV to choose between potential alphas
mse = []
for ccp_alpha in ccp_alphas:
    scores=cross_val_score(DecisionTreeClassifier(criterion="gini",random_state=0,ccp_alpha=ccp_alpha),X,y,cv=KFold(10,shuffle=True,random_state=0),scoring="accuracy")
    mse.append(np.mean(scores))
alpha=ccp_alphas[np.argmax(mse)]

#re-estimate model with chosen alpha, note that tree is smaller
pruned_tree=DecisionTreeClassifier(criterion="gini",ccp_alpha=alpha,random_state=0)
pruned_tree.fit(X,y)
t=tree.export_text(pruned_tree)
print(t)


a_pruned=np.mean(cross_val_score(pruned_tree,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))

param_grid = {'max_depth': [2, 3, 4, 5, None],'min_samples_leaf': [1, 5, 10, 20]}
tmodel=DecisionTreeClassifier(criterion="gini",random_state=0)
grid = GridSearchCV(tmodel, param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='accuracy')
grid.fit(X,y)
depth=grid.best_params_["max_depth"]
leafsize=grid.best_params_["min_samples_leaf"]
best_tree=DecisionTreeClassifier(criterion="gini",max_depth=depth,min_samples_leaf=leafsize,random_state=0)
best_tree.fit(X,y)
t=tree.export_text(best_tree)
print(t)
a_besttree=np.mean(cross_val_score(best_tree,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))



#Now let's do an example with 3 classes instead of 2
y=(y_continuous>(np.mean(y_continuous)+np.std(y_continuous)))*2 + ((y_continuous<=(np.mean(y_continuous)+np.std(y_continuous))) & (y_continuous > (np.mean(y_continuous)-np.std(y_continuous))))*1

tmodel=DecisionTreeClassifier(criterion="gini",max_depth=3,min_samples_leaf=10,random_state=0)
tmodel.fit(X,y)
#Note I use scoring="accuracy" here!
a_small=np.mean(cross_val_score(tmodel,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))


#cost complexity pruning
#start by building big tree (no limit on depth)
tmodel=DecisionTreeClassifier(criterion="gini",random_state=0)
tmodel.fit(X,y)
a_big=np.mean(cross_val_score(tmodel,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))

#get the potential alphas using cost_complexity_pruning_path function
path = tmodel.cost_complexity_pruning_path(X, y)
ccp_alphas = path.ccp_alphas

#use 10-folds CV to choose between potential alphas
mse = []
for ccp_alpha in ccp_alphas:
    scores=cross_val_score(DecisionTreeClassifier(random_state=0,ccp_alpha=ccp_alpha),X,y,cv=KFold(10,shuffle=True,random_state=0),scoring="accuracy")
    mse.append(np.mean(scores))
alpha=ccp_alphas[np.argmax(mse)]

#re-estimate model with chosen alpha, note that tree is smaller
pruned_tree=DecisionTreeClassifier(criterion="gini",ccp_alpha=alpha,random_state=0)
pruned_tree.fit(X,y)


a_pruned=np.mean(cross_val_score(pruned_tree,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))

param_grid = {'max_depth': [2, 3, 4, 5, None],'min_samples_leaf': [1, 5, 10, 20]}
tmodel=DecisionTreeClassifier(criterion="gini",random_state=0)
grid = GridSearchCV(tmodel, param_grid,cv=KFold(10,shuffle=True,random_state=0),scoring='accuracy')
grid.fit(X,y)
depth=grid.best_params_["max_depth"]
leafsize=grid.best_params_["min_samples_leaf"]
best_tree=DecisionTreeClassifier(criterion="gini",max_depth=depth,min_samples_leaf=leafsize,random_state=0)
best_tree.fit(X,y)
t=tree.export_text(best_tree)
print(t)
a_besttree=np.mean(cross_val_score(best_tree,X,y,scoring="accuracy",cv=KFold(10,shuffle=True,random_state=0)))



