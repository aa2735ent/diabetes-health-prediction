df <- read.csv(
  "data/diabetes_binary_health_indicators_BRFSS2015.csv"
)

str(df)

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

str(df)

library(caret)

# Reproducible train/test split
set.seed(123)

train_index <- createDataPartition(
  df$Diabetes_binary,
  p = 0.8,
  list = FALSE
)

train_data <- df[train_index, ]
test_data <- df[-train_index, ]

dim(train_data)
dim(test_data)