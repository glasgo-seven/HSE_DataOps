# Войти в интерактивный режим
docker compose exec db psql -U mluser -d mldb

# Внутри psql выполнить:
\dt                    # показать таблицы
\d users               # показать структуру таблицы users
SELECT * FROM users;   # выбрать данные