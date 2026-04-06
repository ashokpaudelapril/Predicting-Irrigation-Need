# Predicting Irrigation Need (Kaggle Playground S6E4)

Multiclass classification project for predicting `Irrigation_Need` (`Low`, `Medium`, `High`) using tabular agricultural and weather data.

## Competition Snapshot
- **Platform:** Kaggle
- **Competition:** Playground Series S6E4 (April 2026)
- **Metric:** Balanced Accuracy
- **Deadline:** April 30, 2026, 11:59 PM UTC

## Project Goal
Build a reliable and reproducible machine learning pipeline that predicts irrigation demand class from soil, weather, crop, and irrigation context features.

## Dataset
This repository currently includes:
- `train.csv` - training data with target (`Irrigation_Need`)
- `test.csv` - test data without target
- `sample_submission.csv` - required submission template

### Shape
- `train.csv`: 630,000 rows (plus header)
- `test.csv`: 270,000 rows (plus header)

### Target
- `Irrigation_Need` in `train.csv`
- Classes: `Low`, `Medium`, `High`

## Feature Groups
- **Soil:** `Soil_Type`, `Soil_pH`, `Soil_Moisture`, `Organic_Carbon`, `Electrical_Conductivity`
- **Weather:** `Temperature_C`, `Humidity`, `Rainfall_mm`, `Sunlight_Hours`, `Wind_Speed_kmh`
- **Crop context:** `Crop_Type`, `Crop_Growth_Stage`, `Season`
- **Irrigation context:** `Irrigation_Type`, `Water_Source`, `Mulching_Used`, `Previous_Irrigation_mm`
- **Location/scale:** `Region`, `Field_Area_hectare`

## Recommended Workflow
1. **EDA**
   - Check class distribution for `Irrigation_Need`
   - Inspect missing values/outliers
   - Review categorical levels and numeric ranges
2. **Preprocessing**
   - Separate numeric and categorical columns
   - Use robust encoding for categories
   - Apply consistent transformations between train/test
3. **Modeling**
   - Start with a baseline model
   - Use stratified cross-validation
   - Optimize for balanced accuracy
4. **Submission**
   - Predict class labels for `test.csv`
   - Create submission file with exact required columns

## Submission Format
Your file must contain:

```csv
id,Irrigation_Need
630000,Low
630001,High
630002,Low
```

Use only class labels: `Low`, `Medium`, `High`.

## Reproducibility Checklist
- Fix random seeds where possible
- Track model version and CV score
- Save preprocessing and model artifacts
- Keep generated submission files versioned by timestamp

## Next Steps
- Add notebooks/scripts for:
  - EDA
  - Baseline training
  - Hyperparameter tuning
  - Submission generation

If you want, I can generate a full starter structure next (`notebooks/`, `src/`, `models/`, `submissions/`) with a baseline training script optimized for balanced accuracy.
