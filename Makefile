.PHONY: dev.install db.migration.new db.migrate db.rollback db.up db.down

# Установка зависимостей
dev.install:
	python -m venv venv
	. venv/bin/activate && pip install --upgrade pip
	. venv/bin/activate && pip install -r requirements.txt

# Создание новой миграции
db.migration.new:
	@echo "Creating migration: $(name)"
	. venv/bin/activate && yoyo new migrations/ -m "$(name)"

# Применение миграций
db.migrate:
	. venv/bin/activate && yoyo apply migrations/ -d "$(DATABASE_URL)"

# Откат миграций
db.rollback:
	. venv/bin/activate && yoyo rollback migrations/ -d "$(DATABASE_URL)" -b

# Запуск БД
db.up:
	docker compose up -d db

# Остановка БД
db.down:
	docker compose down