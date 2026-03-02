# 1. Установить зависимости
make dev.install

# 2. Запустить БД
make db.up

# 3. Создать первую миграцию
make db.migration.new name="users: create table"
# (откроется vim, нажмите :wq! для сохранения)

# 4. Применить миграцию
make db.migrate

# 5. Откатить миграцию
make db.rollback

# 6. Применить снова
make db.migrate

# 7. Создать вторую миграцию
make db.migration.new name="users: add lastname"

# 8. Применить вторую миграцию
make db.migrate

# 9. Подключиться к БД для проверки
docker compose exec db psql -U mluser -d mldb -c "\dt"
docker compose exec db psql -U mluser -d mldb -c "SELECT * FROM users;"