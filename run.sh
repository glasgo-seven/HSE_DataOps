docker compose up -d db

docker compose run --rm airflow-webserver airflow db init
docker compose run --rm airflow-webserver airflow db migrate

docker compose up -d airflow-webserver airflow-scheduler airflow-triggerer

docker compose exec -it airflow-webserver airflow users create \
    --username admin \
    --firstname Admin \
    --lastname User \
    --role Admin \
    --email admin@example.com \
    --password admin_secret

docker compose logs -f airflow-scheduler
