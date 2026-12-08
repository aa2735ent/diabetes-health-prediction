library(caret)
library(e1071)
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

# Full training set proved computationally expensive for SVM
small_train <- train_data[
  sample(nrow(train_data), 20000),
]

# Radial kernel selected to allow non-linear class boundaries
svm_model <- svm(
  Diabetes_binary ~ .,
  data = small_train,
  kernel = "radial",
  probability = TRUE
)

svm_model

svm_pred <- predict(
  svm_model,
  newdata = test_data,
  probability = TRUE
)

confusionMatrix(
  svm_pred,
  test_data$Diabetes_binary
)

svm_pred_prob <- attr(
  svm_pred,
  "probabilities"
)[, 2]

# ROC-AUC is reported because the classes are imbalanced
roc_obj <- roc(
  test_data$Diabetes_binary,
  svm_pred_prob
)

auc(roc_obj)

plot(roc_obj)