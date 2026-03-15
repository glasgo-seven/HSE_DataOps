mkdir -p configs

docker-compose up -d

docker-compose logs prometheus
docker-compose logs grafana
docker-compose logs node-exporter

docker-compose logs -f
