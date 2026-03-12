from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

with DAG('single_task', start_date=datetime(2024, 1, 1), schedule_interval=None, catchup=False):
    task = BashOperator(task_id='print_date', bash_command='date')