#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"
source .venv/bin/activate

DATA="$HOME/air_quality_project/dataset/data.csv"
[ -f "$DATA" ] || { echo "Dataset not found: $DATA"; exit 1; }

export PYSPARK_PYTHON="$(which python)"
export PYSPARK_DRIVER_PYTHON="$PYSPARK_PYTHON"

hdfs dfs -mkdir -p /air_quality/raw /air_quality/processed
hdfs dfs -test -e /air_quality/raw/data.csv || hdfs dfs -put "$DATA" /air_quality/raw/

mkdir -p executed
for nb in 01_data_quality_cleaning_sql_eda.ipynb 02_regression_modelling.ipynb; do
    jupyter nbconvert --to notebook --execute "$nb" \
        --output-dir executed --ExecutePreprocessor.timeout=-1
done
echo "Finished. Executed notebooks are in ./executed"
