# Predicting Diabetes from Health Indicators with Machine Learning and Deep Learning

MAST6100 Final Project – University of Kent (2026)

## Project Overview

This project investigates whether diabetes and prediabetes can be predicted using demographic, lifestyle and health-related indicators collected through the CDC Behavioural Risk Factor Surveillance System (BRFSS). Multiple machine learning and deep learning classification models will be developed and compared to evaluate predictive performance, interpretability and practical usefulness.

## Research Question

How accurately can classical machine learning models and a deep neural network predict whether a person has diabetes or prediabetes from lifestyle, health and demographic survey responses, and what are the trade-offs between predictive performance, interpretability and fairness?

## Sub-Questions

1. Which model (Logistic Regression, Support Vector Machine, Random Forest and Neural Network) performs best on this imbalanced health dataset?

2. Which health and lifestyle indicators are most strongly associated with diabetes risk?

3. What are the limitations of using self-reported survey data, and could predictive performance differ across demographic groups such as sex, income and education level?

## Dataset

### CDC Diabetes Health Indicators Dataset (BRFSS 2015)

Source:
https://archive.ics.uci.edu/dataset/891/cdc+diabetes+health+indicators

Kaggle version:
https://www.kaggle.com/datasets/alexteboul/diabetes-health-indicators-dataset

File used:

diabetes_binary_health_indicators_BRFSS2015.csv

### Dataset Characteristics

- 253,680 observations
- 21 predictor variables
- Binary classification target
- No missing values reported

### Predictor Variables

The dataset includes demographic, lifestyle and health-related variables such as:

- BMI
- High blood pressure
- High cholesterol
- Smoking history
- Physical activity
- Fruit and vegetable consumption
- Alcohol consumption
- Health coverage
- General health
- Physical health
- Mental health
- Age
- Sex
- Education level
- Income level

### Target Variable

Diabetes_binary

- 0 = No diabetes
- 1 = Prediabetes or diabetes

## Planned Models

1. Logistic Regression
2. Support Vector Machine (SVM)
3. Random Forest
4. Neural Network

## Validation Strategy

- Train/Test Split
- Cross Validation
- Performance comparison across all models

## Evaluation Metrics

- Accuracy
- Precision
- Recall
- F1 Score
- ROC-AUC

## Repository Structure

data/          Dataset files

code/          R scripts

results/       Figures, model outputs and evaluation results

report/        Final written report

slides/        Presentation slides

## Expected Methodology

1. Data acquisition and inspection
2. Exploratory data analysis
3. Data preprocessing
4. Logistic Regression modelling
5. Support Vector Machine modelling
6. Random Forest modelling
7. Neural Network modelling
8. Model comparison and evaluation
9. Discussion of findings, limitations and bias

## Author

Al-Ameen Animashaun 