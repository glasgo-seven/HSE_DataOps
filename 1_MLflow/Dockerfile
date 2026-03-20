FROM python:3.11-slim

WORKDIR /app

RUN pip install --no-cache-dir mlflow psycopg2-binary

EXPOSE 5000

CMD ["mlflow", "server", "--backend-store-uri", "postgresql://mlflow_user:mlflow_pass@mlflow_db:5432/mlflow_db", "--default-artifact-root", "/app/mlruns", "--host", "0.0.0.0", "--port", "5000"]
