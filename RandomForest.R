tips <- tip
head(tips)
dim(tips)

# Response variable
tips$tip_percent <- tips$tip / tips$total_bill

# Multiple linear regression
cat("Full model\n")
full_model <- lm(tip_percent ~ total_bill + size + sex + smoker + day + time,
                 data = tips)
print(summary(full_model))
cat("AIC:", AIC(full_model), "\n")
cat("BIC:", BIC(full_model), "\n")

# Scatter plot
plot(tips$total_bill, tips$tip_percent,
     xlab = "Total Bill",
     ylab = "Tip Percentage",
     main = "Tip Percentage vs Total Bill")

abline(lm(tip_percent ~ total_bill, data = tips), col = "red")

# Histogram plot
hist(tips$tip_percent,
     xlab = "Tip Percentage",
     main = "Distribution of Tip Percentage")

print(summary(full_model)$r.squared)
print(summary(full_model)$adj.r.squared)

# error metrics
pred = predict(full_model, data = tips)
# rmse
rmse = sqrt(mean((tips$tip_percent - pred)^2))
cat("RMSE: ", rmse, "\n")
# mae
mae = mean(abs(tips$tip_percent - pred))
cat("MAE: ", mae, "\n")

# alternate models

# Log-transformed Linear Regression
cat("Log-transformed Linear Regression", "\n")
tips$log_tip_percent = log(tips$tip_percent)
log_model = lm(log_tip_percent ~ total_bill + size + sex + smoker + day + time,
               data = tips)
print(summary(log_model))
print("#--------------")

# Random Forest
cat("Random Forest", "\n")
library(randomForest)
set.seed(5533)
rf_model = randomForest(tip_percent ~ total_bill + size + sex + smoker + day + time,
                        data = tips, ntree = 500, importance = TRUE)
print(rf_model)
cat("Importance: ", importance(rf_model), "\n")
cat("Var Importance Plot: ", varImpPlot(rf_model, main = "Random Forest"), "\n")


# Interaction model
cat("Interaction model", "\n")
inter_model = lm(tip_percent ~ total_bill * size + sex + smoker + day + time,
                  data = tips)
print(summary(inter_model))
cat("AIC:", AIC(inter_model), "\n")
cat("BIC:", BIC(inter_model), "\n")

# Removing variables
cat("Removing variables", "\n")

cat("No bill", "\n")
mod_no_bill = lm(tip_percent ~ size + sex + smoker + day + time, data = tips)
print(summary(mod_no_bill))
cat("AIC:", AIC(mod_no_bill), "\n")
cat("BIC:", BIC(mod_no_bill), "\n")

cat("No cat", "\n")
mod_no_cat = lm(tip_percent ~ total_bill + size, data = tips)
print(summary(mod_no_cat))
cat("AIC:", AIC(mod_no_cat), "\n")
cat("BIC:", BIC(mod_no_cat), "\n")

cat("No size", "\n")
mod_no_size = lm(tip_percent ~ total_bill + sex + smoker + day + time, data = tips)
print(summary(mod_no_size))
cat("AIC:", AIC(mod_no_size), "\n")
cat("BIC:", BIC(mod_no_size), "\n")

cat("Only bill", "\n")
mod_only_bill = lm(tip_percent ~ total_bill, data = tips)
print(summary(mod_only_bill))
cat("AIC:", AIC(mod_only_bill), "\n")
cat("BIC:", BIC(mod_only_bill), "\n")

cat("Train/test split", "\n")
n = nrow(tips)
trainIndex = sample(1:n, 0.8*n)
train = tips[trainIndex, ]
test = tips[-trainIndex, ]
predTest = predict(full_model, newdata=test)
rmseTest = sqrt(mean((test$tip_percent - predTest)^2))
maeTest = mean(abs(test$tip_percent - predTest))
cat("predTest", "\n")
print(predTest)
cat("rmseTest", "\n")
print(rmseTest)
cat("maeTest", "\n")
print(maeTest)
