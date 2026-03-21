import mlflow

mlflow.set_tracking_uri("http://localhost:5000")

with mlflow.start_run(run_name="prompt_experiment"):
    mlflow.log_param("prompt_v1", "Ты полезный ассистент. Отвечай кратко.")
    mlflow.log_param("prompt_v2", "Ты экспертный ассистент. Отвечай подробно.")