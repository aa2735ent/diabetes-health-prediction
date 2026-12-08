df <- read.csv(
  "data/diabetes_binary_health_indicators_BRFSS2015.csv"
)

summary(df)

table(df$Diabetes_binary)

colSums(is.na(df))

# BMI by diabetes status
boxplot(BMI ~ Diabetes_binary,
        data = df,
        main = "BMI by Diabetes Status",
        xlab = "Diabetes Status",
        ylab = "BMI")

# General health by diabetes status
boxplot(GenHlth ~ Diabetes_binary,
        data = df,
        main = "General Health by Diabetes Status",
        xlab = "Diabetes Status",
        ylab = "General Health Score")

# Age distribution
boxplot(Age ~ Diabetes_binary,
        data = df,
        main = "Age by Diabetes Status",
        xlab = "Diabetes Status",
        ylab = "Age Category")

# Additional data quality checks
sum(duplicated(df))

nrow(df) - sum(duplicated(df))

range(df$BMI)
