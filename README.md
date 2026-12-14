# STAT-4052-Final
Elliot Fergle, Emma Feng, Brody Schaffner, & Minah Elsawy 


 Multiple Linear Regression, GAM, & Random Forest

# Main Title (H1) Introduction

For our final paper, our group has chosen to analyze a restaurant tipping dataset to see what the best predictors are for tipping percentage. To do this, we utilize a random forest model for our non-parametric model, as well as multiple linear regression and GAM as the other models being used for this study.

Tipping culture is an interesting facet of American culture. While most restaurants do not require customers to tip, the workers wages are reliant on customers tipping. The general rule of thumb is for customers to tip 20%, but in reality what people chose to tip can be highly variable.

We aim to use these models to accurately predict tip proportion. These insights can be highly useful for those who work within a tip-based salary field. The more accurate our models can provide, the better insight it can give workers so that they may potentially earn more income. 

Beyond prediction, these models can also be used for interpreting this data. Through this analysis we can use these models to see which variables are the most important and how they impact how the model performs.

=======================================================================
Methods

The dataset being utilized has 244 observations and 7 variables: Tip, Total Bill, Gender, Smoker, Size,  Day, Time. To generate tip percentage, a seventh variable was made for each observation, tip_percent. It was created by taking the tip variable and dividing it by the same observation Total Bill variable. Tip was then omitted from the model.

======================================================================

Random Forest

Random Forest is a machine learning algorithm that combines the output of multiple independent decision trees, a “forest”, in order to make a prediction. We utilized this to fulfill our non-parametric model requirement, intending to predict potential tip percentage by determining the most relevant predictor variable. 

Generalized Additive Model (GAM

Generalized Additive Model (GAM) is a generalized linear model in which the linear response variable depends linearly on unknown smooth functions of some predictor variable. Interest focuses on inference about these smooth functions

Multiple Linear Regression

Multiple Linear Regression is a statistical modeling technique used to examine the linear relationship between a response variable and two or more predictor variables. Coefficients are estimated by minimizing the sum of squared differences between the observed and predicted response variables. 

==============================================================

Result 



Random Forest
When computing the random forest model, it ended up being our strongest predicting model yielding a  Test MAE of 3.32% and a RSME of 4.24%. A percentage difference within tipping level can greatly affect what a worker could take home at the end of the day, so it's worth noting the difference between those analysis scores. Its cross-validated RSME was 6.62%.


Both variable importance plots mark total_bill as the most important variable in both reducing node impurities and how much it contributes to the model. While no other variables stand out as much in the Increase to Node Purity graph, the Day variable stands out more than the other remaining variables in the percentage increase to MSE graph, implying it had more importance in this mode than the remaining variables.

RSME struggles more with extreme values, so it being wider than MAE makes sense given that while not the most common, unexpected tips in both directions do not occur exceptionally rarely either. MAE is less affected by these outliers.

Regardless of which test though, it is interesting that this test had the best Test RSME and MAE, but the worst cross-validated RSME. A possible interpretation for the reasoning behind this is that within the dataset there is high variability on tip proportion. Because random forest as a method is also more sensitive to outliers than the other models being tested, this could explain the poorer CV RSME.








