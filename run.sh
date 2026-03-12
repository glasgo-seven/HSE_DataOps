docker compose up -d db
docker compose logs db

docker compose up -d minio
docker compose logs minio

docker compose up -d lakefs
docker compose logs lakefs
