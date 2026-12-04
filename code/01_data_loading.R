rm(list = ls())

df <- read.csv(
  "data/diabetes_binary_health_indicators_BRFSS2015.csv"
)

dim(df)

names(df)

head(df)

str(df)

table(df$Diabetes_binary)