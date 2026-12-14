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

Generalized Additive Model (GAM) is a generalized linear model in which the linear response variable depends linearly on unknown smooth functions of some predictor variable. Interest focuses on inference about these smooth functions

# Multiple Linear Regression

Multiple Linear Regression is a statistical modeling technique used to examine the linear relationship between a response variable and two or more predictor variables. Coefficients are estimated by minimizing the sum of squared differences between the observed and predicted response variables. 


# Result 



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









