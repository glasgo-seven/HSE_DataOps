import os

c = get_config()

# Адрес подключения
c.JupyterHub.bind_url = 'http://0.0.0.0:8000'

# Секрет cookie (из env или сгенерированный)
c.JupyterHub.cookie_secret = os.getenv('JUPYTERHUB_COOKIE_SECRET', 'dev_secret')

# Аутентификатор (Dummy для теста, требует установки jupyterhub-dummyauthenticator)
# Для продакшена используйте PAM или OAuth
c.JupyterHub.authenticator_class = 'dummy'

# Администраторы
c.Authenticator.admin_users = {'admin'}

# Спавнер процессов локально
c.JupyterHub.spawner_class = 'localprocess'

# Команда запуска для пользователей
c.Spawner.cmd = ['jupyter-lab']