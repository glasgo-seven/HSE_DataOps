from airflow import DAG
from airflow.operators.bash import BashOperator
from datetime import datetime

with DAG('dependent_tasks', start_date=datetime(2024, 1, 1), schedule_interval=None, catchup=False):
    task1 = BashOperator(task_id='task_1', bash_command='echo 1')
    task2 = BashOperator(task_id='task_2', bash_command='echo 2')
    task3 = BashOperator(task_id='task_3', bash_command='echo 3')
    
    task1 >> task2 >> task3