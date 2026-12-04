df <- read.csv(
  "data/diabetes_binary_health_indicators_BRFSS2015.csv"
)

summary(df)

table(df$Diabetes_binary)

colSums(is.na(df))

