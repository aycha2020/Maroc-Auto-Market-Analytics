"""
DAG d'automatisation du pipeline dbt (Bronze -> Silver -> Gold) sur Snowflake.
Simule le mécanisme d'actualisation des données demandé dans le cahier des charges.
"""
from datetime import datetime, timedelta

from airflow import DAG
from airflow.operators.bash import BashOperator

DBT_PROJECT_DIR = "/opt/project/dbt/dbt"

default_args = {
    "owner": "data-analyst",
    "retries": 1,
    "retry_delay": timedelta(minutes=5),
}

with DAG(
    dag_id="auto_dw_dbt_pipeline",
    description="Actualisation quotidienne du data warehouse voitures (dbt seed -> run -> test)",
    default_args=default_args,
    schedule="@daily",          # tous les jours ; utiliser un cron (ex: "0 6 * * *") pour une heure précise
    start_date=datetime(2026, 7, 1),
    catchup=False,
    tags=["dbt", "snowflake", "auto_dw"],
) as dag:

    dbt_seed = BashOperator(
        task_id="dbt_seed",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt seed --profiles-dir .",
    )

    dbt_run = BashOperator(
        task_id="dbt_run",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt run --profiles-dir .",
    )

    dbt_test = BashOperator(
        task_id="dbt_test",
        bash_command=f"cd {DBT_PROJECT_DIR} && dbt test --profiles-dir .",
    )

    dbt_seed >> dbt_run >> dbt_test