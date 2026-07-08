from airflow import DAG
from airflow.operators.bash import BashOperator
from airflow.operators.python import PythonOperator
from datetime import datetime, timedelta

# ============================================================
# Section 1: Default Arguments
# ============================================================
default_args = {
    'owner': 'yassine',
    'depends_onpast': False,
    'start_date': datetime(2025, 1, 1),
    'email_on_failure': False,
    'email_on_retry': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=2),
}

# ============================================================
# Section 2: DAG Definition
# ============================================================

dag = DAG(
    'climate_data_pipeline',
    default_args=default_args,
    description='ELT pipeline for climate analysis project',
    schedule_interval='@daily', 
    catchup=False,
    tags= ['climate','dbt'],
)

# ============================================================
# Section 3: Task Definitions
# ============================================================

# Task 1: Run the data download script

task_download_data =BashOperator(
    task_id='download_data',
    bash_command='cd /c/Users/hp/Desktop/climate-analysis-project && python notebooks/download_data.py',
    dag=dag,
)

# Task 2: Run the import-to-DuckDB script
task_import_data =BashOperator(
    task_id='import_data_to_duckdb',
    bash_command='cd /c/Users/hp/Desktop/climate-analysis-project && python notebooks/import_raw_data.py',
    dag=dag,
)

# Task 3: Run dbt run to build all models
task_dbt_run = BashOperator(
    task_id='dbt_run',
    bash_command='cd /c/Users/hp/Desktop/climate-analysis-project/dbt_project/climate_analysis && dbt run',
    dag=dag,
)

# Task 4: Run dbt test to check data quality
task_dbt_test = BashOperator(
    task_id='dbt_test',
    bash_command='cd /c/Users/hp/Desktop/climate-analysis-project/dbt_project/climate_analysis && dbt test',
    dag=dag,
)
# ============================================================
# Section 4: Dependencies (Execution Order)
# ============================================================
task_download_data >> task_import_data >> task_dbt_run >> task_dbt_test