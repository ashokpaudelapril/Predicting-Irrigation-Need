# Predicting Irrigation Need (Kaggle Playground S6E4)

This is my Kaggle multiclass classification project for predicting `Irrigation_Need` (`Low`, `Medium`, `High`) from tabular agricultural and weather features.

## Competition Snapshot
- **Platform:** Kaggle
- **Competition:** Playground Series S6E4 (April 2026)
- **Metric:** Balanced Accuracy
- **Deadline:** April 30, 2026, 11:59 PM UTC

## What I Built
I built a baseline pipeline that:
- loads and validates the competition files,
- preprocesses mixed numeric and categorical features,
- trains a multiclass model with stratified cross-validation,
- reports balanced accuracy on validation,
- generates a Kaggle-ready submission file.

## Dataset
I am using the standard competition files in the `Data/` folder:
- `train.csv` - includes the target `Irrigation_Need`
- `test.csv` - no target column
- `sample_submission.csv` - submission template

### Data Size
- `train.csv`: 630,000 rows + header
- `test.csv`: 270,000 rows + header

### Target
- Column: `Irrigation_Need`
- Classes: `Low`, `Medium`, `High`

## Feature Groups
- **Soil:** `Soil_Type`, `Soil_pH`, `Soil_Moisture`, `Organic_Carbon`, `Electrical_Conductivity`
- **Weather:** `Temperature_C`, `Humidity`, `Rainfall_mm`, `Sunlight_Hours`, `Wind_Speed_kmh`
- **Crop context:** `Crop_Type`, `Crop_Growth_Stage`, `Season`
- **Irrigation context:** `Irrigation_Type`, `Water_Source`, `Mulching_Used`, `Previous_Irrigation_mm`
- **Location/scale:** `Region`, `Field_Area_hectare`

## Project Files
- `irrigation_solution_baseline.ipynb` - editable source notebook
- `irrigation_solution_baseline.executed.ipynb` - executed notebook artifact
- `run_pipeline.sh` - script to execute notebook end-to-end
- `Data/submission_baseline.csv` - generated baseline submission file

## How I Run It
1. Create and activate a virtual environment.
2. Install dependencies from `requirements.txt`.
3. Execute:

```bash
./run_pipeline.sh
```

By default, the pipeline runs in fast mode for quicker iteration.

## Submission Format
For Kaggle, my output file must be exactly like this:

```csv
id,Irrigation_Need
630000,Low
630001,High
630002,Low
```

Allowed labels are only: `Low`, `Medium`, `High`.

## Reproducibility Notes
To keep results reproducible, I use fixed seeds where possible and keep the same preprocessing flow between train and test.

## Current Status
My baseline submission is available at `Data/submission_baseline.csv` and is formatted for direct Kaggle upload.
