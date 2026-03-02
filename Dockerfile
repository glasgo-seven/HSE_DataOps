FROM python:3.12-slim

# Установка Node.js для configurable-http-proxy
RUN apt-get update && apt-get install -y nodejs npm && rm -rf /var/lib/apt/lists/*

# Установка JupyterHub и JupyterLab
RUN pip install --no-cache-dir jupyterhub jupyterlab

# Установка configurable-http-proxy
RUN npm install -g configurable-http-proxy

# Создание пользователя и директорий
RUN useradd -m -s /bin/bash jupyter
USER jupyter
WORKDIR /home/jupyter

# Порт JupyterHub
EXPOSE 8000

CMD ["jupyterhub", "--config", "/etc/jupyterhub/jupyterhub_config.py"]