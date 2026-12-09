library(caret)
library(neuralnet)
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

train_data_nn <- train_data
test_data_nn <- test_data

# Neural networks require numeric inputs
train_data_nn[] <- lapply(
  train_data_nn,
  function(x) {
    if (is.factor(x)) as.numeric(as.character(x))
    else x
  }
)

test_data_nn[] <- lapply(
  test_data_nn,
  function(x) {
    if (is.factor(x)) as.numeric(as.character(x))
    else x
  }
)

# A smaller training sample was used to reduce neural network training time
set.seed(123)

small_train_nn <- train_data_nn[
  sample(nrow(train_data_nn), 5000),
]

# Neural network model for diabetes prediction
nn_model <- neuralnet(
  Diabetes_binary ~ .,
  data = small_train_nn,
  hidden = 3,
  linear.output = FALSE,
  stepmax = 1e6
)

nn_model

test_inputs <- test_data_nn[
  ,
  -which(names(test_data_nn) == "Diabetes_binary")
]

nn_pred <- compute(
  nn_model,
  test_inputs
)

nn_pred_prob <- nn_pred$net.result

nn_pred_class <- ifelse(
  nn_pred_prob > 0.5,
  1,
  0
)

nn_pred_class <- factor(
  nn_pred_class,
  levels = c(0, 1)
)

confusionMatrix(
  nn_pred_class,
  test_data$Diabetes_binary
)

# ROC-AUC is reported because the classes are imbalanced
roc_obj <- roc(
  test_data$Diabetes_binary,
  as.vector(nn_pred_prob)
)

auc(roc_obj)

plot(roc_obj)
