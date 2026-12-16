from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    "owner": "analytics-engineering",
    "retries": 2,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="smart_benefits_daily_dbt_pipeline",
    default_args=default_args,
    start_date=datetime(2026, 1, 1),
    schedule_interval="0 6 * * *",
    catchup=False,
) as dag:

    dbt_run = BashOperator(
        task_id="run_dbt_models",
        bash_command="cd /opt/airflow/dbt && dbt run --select staging marts",
    )

    dbt_test = BashOperator(
        task_id="test_dbt_data_quality",
        bash_command="cd /opt/airflow/dbt && dbt test --select marts",
    )

    dbt_run >> dbt_test
