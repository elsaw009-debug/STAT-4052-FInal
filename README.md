# STAT-4052-Final
Elliot Fergle, Emma Feng, Brody Schaffner, & Minah Elsawy 


 Multiple Linear Regression, GAM, & Random Forest

# Introduction

For our final paper, our group has chosen to analyze a restaurant tipping dataset to see what the best predictors are for tipping percentage. To do this, we utilize a random forest model for our non-parametric model, as well as multiple linear regression and GAM as the other models being used for this study.

Tipping culture is an interesting facet of American culture. While most restaurants do not require customers to tip, the workers wages are reliant on customers tipping. The general rule of thumb is for customers to tip 20%, but in reality what people chose to tip can be highly variable.

We aim to use these models to accurately predict tip proportion. These insights can be highly useful for those who work within a tip-based salary field. The more accurate our models can provide, the better insight it can give workers so that they may potentially earn more income. 

Beyond prediction, these models can also be used for interpreting this data. Through this analysis we can use these models to see which variables are the most important and how they impact how the model performs.


# Methods

The dataset being utilized has 244 observations and 7 variables: Tip, Total Bill, Gender, Smoker, Size,  Day, Time. To generate tip percentage, a seventh variable was made for each observation, tip_percent. It was created by taking the tip variable and dividing it by the same observation Total Bill variable. Tip was then omitted from the model.


# Random Forest

Random Forest is a machine learning algorithm that combines the output of multiple independent decision trees, a “forest”, in order to make a prediction. We utilized this to fulfill our non-parametric model requirement, intending to predict potential tip percentage by determining the most relevant predictor variable. 

# Generalized Additive Model (GAM

Generalized Additive Model (GAM) is a generalized linear model in which the linear response variable depends linearly on unknown smooth functions of some predictor variable. Interest focuses on inference about these smooth functions.

# Multiple Linear Regression

Multiple Linear Regression is a statistical modeling technique used to examine the linear relationship between a response variable and two or more predictor variables. Coefficients are estimated by minimizing the sum of squared differences between the observed and predicted response variables. 


# Result 

Across the board, all the models found the total bill to be the best indicator for both tip size and tip percentage. We found that a larger bill was a good indicator for a larger tip, but a smaller tip percentage. This was true against all three models. 

Interestingly, all models provided  similar results. Some metrics we pulled from each of the models were only different by less than a hundredth of a percent. The simple GAM model we used had the best cross-validated RSME, and Random Forest gave the best Test RSME and MAE.
 <img width="629" height="234" alt="Screenshot 2026-12-14 at 5 25 04 PM" src="https://github.com/user-attachments/assets/434343b9-78b4-4a62-a49c-abfc7e43c516" />



# Random Forest
When computing the random forest model, it ended up being our strongest predicting model yielding a  Test MAE of 3.32% and a RSME of 4.24%. A percentage difference within tipping level can greatly affect what a worker could take home at the end of the day, so it's worth noting the difference between those analysis scores. Its cross-validated RSME was 6.62%.

  <img width="585" height="257" alt="Screenshot 2026-12-13 at 11 50 45 PM" src="https://github.com/user-attachments/assets/8f27fe62-42ab-4dd0-8573-99a8d1f08e4d" />


Both variable importance plots mark total_bill as the most important variable in both reducing node impurities and how much it contributes to the model. While no other variables stand out as much in the Increase to Node Purity graph, the Day variable stands out more than the other remaining variables in the percentage increase to MSE graph, implying it had more importance in this mode than the remaining variables.

RSME struggles more with extreme values, so it being wider than MAE makes sense given that while not the most common, unexpected tips in both directions do not occur exceptionally rarely either. MAE is less affected by these outliers.

Regardless of which test though, it is interesting that this test had the best Test RSME and MAE, but the worst cross-validated RSME. A possible interpretation for the reasoning behind this is that within the dataset there is high variability on tip proportion. Because random forest as a method is also more sensitive to outliers than the other models being tested, this could explain the poorer CV RSME.

# Generalized Additive Model (GAM)

Analyzing the data utilizing GAM, there were two models that stood out as competing for the best model. For predictive analysis, using a very simplified model was found to yield the best test and cross validation RSME value of 4.39% and 6.28%, respectively. That model was tip percentage by the smoothed variable for total bill cost. While it yielded the best predictive outcomes, it had one of the worst R2, AIC, and explained deviance values. The absence of all other variables in the model does have a massive negative impact on the interpretability of that model.

  <img width="677" height="317" alt="Screenshot 2026-12-13 at 11 51 56 PM" src="https://github.com/user-attachments/assets/6aee7ac8-323b-428d-96ba-642442a3b3ac" />


The model found to be the strongest for interpretability was the complex GAM model, which represented tip percentage against all variables, plus each other variable's interaction with total_bill price. There is a concern with overfitting, this model had many variables, but each additional interaction raised both adjusted R2  and Explained Deviance values, and dropped the AIC. Since we still see the AIC dropping even though it is a metric that penalizes overfitting, we find it to be the best model for interpretation of the dataset.

Even though the simple GAM model has the best CV RSME out of any model in this paper, it is still quite large at over 6%. Given the goal of wanting to either predict tip percentage, or know the best predictors are, there is still a large gap. While there are insights that can be pulled from the interpretation of our results, the RSME is large enough it is hard to use for accurate predictions. Both of these models did however show both how important total bill is when analyzing tip percentage, but also showing how much more deviance is explained by treating total bill as a non-linear variable.

  <img width="674" height="276" alt="Screenshot 2026-12-13 at 11 52 15 PM"   src="https://github.com/user-attachments/assets/86f1a061-b8a8-41bc-a774-b9d7c41cf073"  />



If we were to not utilize any smoothing and just look at the linear model, total_bill seems to have a consistent negative effect on tipping percentage because that is the constraint of the linear model. But when using a GAM, we can analyze if a metric is non-linear, which captures the positive smooth effect of total_bill  on small bills under about $20.

While none of the GAM tests outperformed the other methods in this paper in prediction, it is the strongest tool in this paper for interpretation. While all models show the importance of the total bill, GAM shows that the metric is better described as a non-linear parameter, and also shows that even with over-fitting every other parameter has enough interaction with the total bill parameter to shape overall model performance.



# Multiple Linear Regression

When analyzing our multiple linear regression, we got a CV and Test RSME of 6.3% and 4.38%, as well as an MAE of 3.56%. While this method is not particularly advanced, it performed very strongly, providing the best Test RSME score out of any test.

Interpretation wise, like all of the models it identified that total bill was significantly contributing to the model, but did not identify any other variables that strongly affected the response variable. With only a .1464 for an adjusted R2 value, there is still a fair amount of underfitting with this model. So while its prediction was strong, and a contender for the best predictive model, its simplicity makes any interpretation beyond anything other than the total bill variable to be limited.



# Discussion

The goal of this study was to predict tip percentage and understand the  factors that influence customers’ tipping behavior. Although the three models used different statistical methods, they all suggested that total bill was an important predictor of tip percentage. In general, customers with higher bills tended to tip a low percentage, which is consistent with previous findings (Green et al., 2003). One possible explanation is that customers may have a typical tip amount in mind and may not increase it proportionally as the bill increases. The other predictors showed weaker relationships with tip percentage compared to total bill.

Although random forest performed the best on the test set, the differences in prediction errors between the three models were relatively small. This suggests that more flexible models may not always lead to  better predictions. Multiple linear regression is still a good choice because it provides similar predictive results, and its coefficients are easier to interpret. However, total bill was the only significant predictor in this model.  GAM, on the other hand, explained more of the deviance by treating total bill as a non-linear variable. It also helps us explore possible interactions with other variables. Therefore, the choice of model depends on whether we are more interested in prediction or understanding the relationship between variables.

One interesting finding is that all three models had higher CV RMSE than test RMSE. This may be partly due to the small sample size. In our 5-fold cross-validation, each model was trained on 156 observations, and validated on only 39 observations, while the final model was trained on all 195 observations. Cross-validation may overestimate the prediction error because fewer observations are used to train the model in each fold (James et al., 2023). In addition, with a small sample size, extreme observations in different folds may have a large impact on RMSE. 

# Conclusion 
In this paper we evaluated three models including Random Forest for our non parametric requirement, as well as Multiple Linear regression and the Generative Additive Model. These three different models were analyzed for their ability to predict the tip percentage a server would receive at the end of a meal, as well as their ability to interpret what variables were the most important when predicting tip percentage. Of the models we utilized, Random Forrest appeared to be the strongest predictor (Test RMSE = 4.24% , Test MAE = 3.34%) compared to our different models. GAM yielded a Test RMSE  = 4.39%, Test MAE = 3.57% and  MLR yielded a Test RMSE = 4.38% , Test MAE = 3.56%. 

Even with Random Forest being the strongest predictive model, a 4.24% error rate under some circumstances can be a lot when it comes to tipping. What servers make in a day is inherently variable. If a server has multiple smaller tables with smaller tabs, this error rate may be less problematic because it could average across the day. However, if a server has only a few tables within a shift that have a lot of people or large tabs, actual tip proportion vs. predicted tip proportion might be inaccurate, thus making it difficult to sample and find an estimated true tip proportion.

A benefit with the context of the dataset is that underpredicting does not cause additional problems if it were to be actively used by a server. While the RSME may be high, any underpredictions do not harm the server. A negative is that if a server puts too much confidence into our models, this could potentially negatively affect them financially if they expect a higher tip percentage than they actually receive.

With our General Additive Model we were able to explain a lot of deviance by smoothing the total_bill predictor while also including smoothed interaction terms as well. With this information, we can see the difference between how small bills and large bills affect the predicted tip proportion. though we only explain about 57% of the deviance of this model. This means there is still a lot unexplained, especially with the overfitting in the complex model potentially artificially increasing that explained deviance metric. In further data collection, it would be interesting to record other terms, such as server experience, or customer characteristics.








