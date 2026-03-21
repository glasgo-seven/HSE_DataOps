FROM python:3.11-slim
RUN pip install jupyterhub jupyterlab configurable-http-proxy
RUN useradd -m -u 1000 jovyan
USER jovyan
WORKDIR /home/jovyan
EXPOSE 8000
CMD ["jupyterhub", "--config", "/etc/jupyterhub/jupyterhub_config.py"]