docker-compose up -d

docker-compose logs lakefs | grep "Access Key ID"

# UI: http://localhost:8000
# MinIO: http://localhost:9001

# Создать bucket 'data'
# Создать репозиторий, указав этот bucket
# Создать ветку, загрузить файл, сделать commit