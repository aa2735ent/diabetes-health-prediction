library(caret)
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

# Baseline GLM for comparison against later models
log_model <- glm(
  Diabetes_binary ~ .,
  data = train_data,
  family = binomial
)

summary(log_model)

log_pred_prob <- predict(
  log_model,
  newdata = test_data,
  type = "response"
)

log_pred <- ifelse(log_pred_prob > 0.5, 1, 0)

log_pred <- factor(
  log_pred,
  levels = c(0, 1)
)

confusionMatrix(
  log_pred,
  test_data$Diabetes_binary
)

# ROC-AUC is reported because the classes are imbalanced
roc_obj <- roc(
  test_data$Diabetes_binary,
  log_pred_prob
)

auc(roc_obj)
plot(roc_obj)

