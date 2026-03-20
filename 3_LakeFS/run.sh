docker-compose up -d lakefs_db

docker-compose up -d minio

docker-compose up -d lakefs

docker-compose logs -f lakefs

# выполнить ОДИН РАЗ
docker-compose exec lakefs lakefs setup --user "${LAKEFS_ADMIN_USER:-admin}" --password "${LAKEFS_ADMIN_PASS:-admin}" --email "${LAKEFS_ADMIN_EMAIL:-admin@example.com}" --no-color

# LakeFS: http://localhost:8000
# MinIO Console: http://localhost:9001

# 1. MinIO: Создать bucket (например, 'data').
# 2. LakeFS: Создать репозиторий, указав этот bucket.
# 3. LakeFS: Создать ветку, загрузить файл, сделать commit.