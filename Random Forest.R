library(randomForest)

tips <- tip
head(tips)
dim(tips)

# Response variable
tips$tip_percent <- tips$tip / tips$total_bill

# Train/Test split
set.seed(1234)
cat("Train/test split", "\n")
n = nrow(tips)
trainIndex = sample(1:n, 0.8*n)
train = tips[trainIndex, ]
test = tips[-trainIndex, ]

# 5-fold CV
set.seed(1234)
K = 5
folds = sample(rep(1:K, length.out = nrow(train)))

cv_mse_rf = numeric(K)

for (k in 1:K) {
  cv_train = train[folds != k, ]
  cv_valid = train[folds == k, ]
  rf_cv = randomForest(
    tip_percent ~ total_bill + size + sex + smoker + day + time,
    data = cv_train, ntree = 500
  )
  cv_pred = predict(rf_cv, newdata = cv_valid)
  cv_mse_rf[k] = mean((cv_valid$tip_percent - cv_pred)^2)
}
cv_rmse_rf = sqrt(mean(cv_mse_rf))
cat("Random Forest CV RMSE:", cv_rmse_rf, "\n")

# Random Forest
cat("Random Forest", "\n")
set.seed(1234)
rf_model = randomForest(tip_percent ~ total_bill + size + sex + smoker + day + time,
                        data = train, ntree = 500, importance = TRUE)
print(rf_model)
print(importance(rf_model))
varImpPlot(rf_model, main = "Random Forest")

# Test set eval
rf_pred = predict(rf_model, newdata = test)
rf_mse = mean((test$tip_percent - rf_pred)^2)
rf_rmse = sqrt(rf_mse)
rf_mae = mean(abs(test$tip_percent - rf_pred))
rf_r2 = 1 - sum((test$tip_percent - rf_pred)^2) /
  sum((test$tip_percent - mean(test$tip_percent))^2)

cat("\nRandom Forest Evaluation\n")
cat("CV MSE:", mean(cv_mse_rf), "\n")
cat("CV RMSE:", cv_rmse_rf, "\n")
cat("Test MSE:", rf_mse, "\n")
cat("Test RMSE:", rf_rmse, "\n")
cat("Test MAE:", rf_mae, "\n")
cat("Test R-squared:", rf_r2, "\n")
