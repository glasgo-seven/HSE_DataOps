mkdir -p dags

# (выполнить один раз)
# docker-compose run --rm airflow-webserver airflow db init

docker-compose run --rm airflow-webserver airflow users create --username admin --password admin --firstname Admin --lastname User --role Admin --email admin@example.com

docker-compose up -d

# Проверка: http://localhost:8080