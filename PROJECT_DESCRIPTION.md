# Predicting Irrigation Need - Project Description

## Overview
This project is for the Kaggle competition **Playground Series S6E4 (April 2026)**.
The objective is to predict the target variable `Irrigation_Need` as one of three classes:
- `Low`
- `Medium`
- `High`

The dataset is tabular and synthetically generated, designed for rapid experimentation with feature engineering and machine learning models.

## Problem Statement
Given environmental, soil, crop, and irrigation-related features, build a multiclass classification model that predicts irrigation demand level for each record in the test set.

## Competition Details
- **Competition:** 2026 Kaggle Playground Series (S6E4)
- **Metric:** Balanced Accuracy
- **Start Date:** April 1, 2026
- **Final Deadline:** April 30, 2026 (11:59 PM UTC)

## Evaluation Metric
Submissions are scored using **balanced accuracy**, which computes recall per class and then averages equally across classes.

This is important because class imbalance can make plain accuracy misleading.

## Dataset Summary
Files:
- `train.csv` (630,000 rows + header)
- `test.csv` (270,000 rows + header)
- `sample_submission.csv` (submission format example)

### Target
- `Irrigation_Need` (only in `train.csv`)

### Key Features (examples)
- Soil: `Soil_Type`, `Soil_pH`, `Soil_Moisture`, `Organic_Carbon`, `Electrical_Conductivity`
- Weather: `Temperature_C`, `Humidity`, `Rainfall_mm`, `Sunlight_Hours`, `Wind_Speed_kmh`
- Crop context: `Crop_Type`, `Crop_Growth_Stage`, `Season`
- Irrigation context: `Irrigation_Type`, `Water_Source`, `Previous_Irrigation_mm`, `Mulching_Used`
- Geography/scale: `Region`, `Field_Area_hectare`

## Expected Deliverable
A valid Kaggle submission CSV:

```csv
id,Irrigation_Need
630000,Low
630001,High
630002,Low
```

## Suggested Modeling Approach
1. Perform exploratory data analysis (EDA) and quality checks.
2. Build preprocessing for mixed numeric + categorical features.
3. Train multiclass models (baseline and tuned).
4. Validate with stratified cross-validation using balanced accuracy.
5. Generate final predictions and prepare submission.

## Risks and Considerations
- Potential class imbalance across `Low`, `Medium`, `High`
- High-cardinality categorical interactions
- Leakage risk from overfitting feature engineering to CV folds

## Success Criteria
- Stable cross-validation balanced accuracy
- Reproducible training pipeline
- Kaggle submission accepted with correct format and class labels
