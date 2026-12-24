INDIA AIR QUALITY: DATA ANALYSIS AND REGRESSION MODELLING
Module: ST7082CEM Big Data Management and Data Visualisation

1. FILES
  01_data_quality_cleaning_sql_eda.ipynb  Cleaning, Spark SQL, EDA, Tableau exports
  02_regression_modelling.ipynb           Regression models for SO2, NO2, RSPM, SPM
  requirements.txt                        Python packages
  setup_env.sh                            Creates the environment and Jupyter kernel
  run_all.sh                              Uploads the data and runs both notebooks

2. PREREQUISITES
  Linux (Ubuntu)
  Python 3.14 (with the venv module)
  Java 17 or 21, with JAVA_HOME set
  Hadoop 3.x with HDFS at hdfs://localhost:9000 (fs.defaultFS)

3. DATASET
  India Air Quality Data (Kaggle), file data.csv: 435,742 rows, 13 columns.
  https://www.kaggle.com/datasets/shrutibhargava94/india-air-quality-data
  Save it as: ~/air_quality_project/dataset/data.csv

4. PATHS
  Notebook 01 writes exports to /home/ubuntu/air_quality_project/results/.
  Notebook 02 reads them from ~/air_quality_project/results/.
  These match only for the user "ubuntu". For any other user, change EXPORT_DIR
  in Notebook 01 to:
      Path.home() / "air_quality_project" / "results" / "tableau_exports"

5. HOW TO RUN
  start-dfs.sh
  bash setup_env.sh
  bash run_all.sh

  To run by hand instead:
  hdfs dfs -mkdir -p /air_quality/raw
  hdfs dfs -put ~/air_quality_project/dataset/data.csv /air_quality/raw/
  source .venv/bin/activate
  jupyter lab
  Then Restart Kernel and Run All Cells: Notebook 01 first, then Notebook 02.

6. FIXED SETTINGS
  Spark master local[2], driver memory 1g, shuffle partitions 4
  Random seed 42; up to 60,000 records per target; 80/20 train/test split

7. EXPECTED RESULTS
  Raw rows: 435,742. Cleaned rows: 435,068 (16 columns).
  HDFS output: /air_quality/processed/cleaned_data
  Exports: 7 CSV files from Notebook 01, 5 from Notebook 02.
  Notebook 02 compares its 48 metric values with a recorded run (tolerance 0.001).

8. RE-RUNS
  Existing export CSVs are never overwritten. A differing new file is placed in
  results/rerun_candidates/. For a completely fresh run, move the old results
  folder elsewhere first.
