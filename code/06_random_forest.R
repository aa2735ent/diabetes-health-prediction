library(caret)
library(randomForest)
library(pROC)

df <- read.csv(
  "data/diabetes_binary_health_indicators_BRFSS2015.csv"
)

binary_vars <- c(
  "Diabetes_binary",
  "HighBP",
  "HighChol",
  "CholCheck",
  "Smoker",
  "Stroke",
  "HeartDiseaseorAttack",
  "PhysActivity",
  "Fruits",
  "Veggies",
  "HvyAlcoholConsump",
  "AnyHealthcare",
  "NoDocbcCost",
  "DiffWalk",
  "Sex"
)

# Convert binary predictors to factors
df[binary_vars] <- lapply(df[binary_vars], factor)

# Reproducible train/test split
set.seed(123)

train_index <- createDataPartition(
  df$Diabetes_binary,
  p = 0.8,
  list = FALSE
)

train_data <- df[train_index, ]
test_data <- df[-train_index, ]

# Ensemble tree model for diabetes prediction
rf_model <- randomForest(
  Diabetes_binary ~ .,
  data = train_data
)

rf_model

rf_pred <- predict(
  rf_model,
  newdata = test_data
)

confusionMatrix(
  rf_pred,
  test_data$Diabetes_binary
)

rf_pred_prob <- predict(
  rf_model,
  newdata = test_data,
  type = "prob"
)[, 2]

# ROC-AUC is reported because the classes are imbalanced
roc_obj <- roc(
  test_data$Diabetes_binary,
  rf_pred_prob
)

auc(roc_obj)

importance(rf_model)

varImpPlot(rf_model)