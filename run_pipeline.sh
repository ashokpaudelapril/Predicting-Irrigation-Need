#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_PY="$PROJECT_DIR/.venv/bin/python"
NOTEBOOK_PATH="$PROJECT_DIR/irrigation_solution_baseline.ipynb"
DATA_DIR="$PROJECT_DIR/Data"
OUTPUT_NOTEBOOK="irrigation_solution_baseline.executed.ipynb"

if [[ ! -x "$VENV_PY" ]]; then
  echo "Virtual environment not found at $VENV_PY"
  echo "Create it first: python3 -m venv .venv"
  exit 1
fi

if [[ ! -f "$NOTEBOOK_PATH" ]]; then
  echo "Notebook not found: $NOTEBOOK_PATH"
  exit 1
fi

if [[ ! -d "$DATA_DIR" ]]; then
  echo "Data directory not found: $DATA_DIR"
  exit 1
fi

# Fast mode defaults for terminal runs (override when needed)
export NB_FAST_MODE="${NB_FAST_MODE:-1}"
export NB_FAST_TRAIN_ROWS="${NB_FAST_TRAIN_ROWS:-30000}"
echo "NB_FAST_MODE=$NB_FAST_MODE NB_FAST_TRAIN_ROWS=$NB_FAST_TRAIN_ROWS"

cd "$DATA_DIR"
"$VENV_PY" -m jupyter nbconvert \
  --to notebook \
  --execute "$NOTEBOOK_PATH" \
  --ExecutePreprocessor.timeout=0 \
  --output "$OUTPUT_NOTEBOOK" \
  --output-dir "$PROJECT_DIR"

echo "Executed notebook saved to: $PROJECT_DIR/$OUTPUT_NOTEBOOK"
echo "Submission file should be generated at: $DATA_DIR/submission_baseline.csv"
