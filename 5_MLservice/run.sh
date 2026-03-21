docker-compose up -d --build
# curl -X POST http://localhost:8001/api/v1/predict -H "Content-Type: application/json" -d '{"features": [1.0, 2.0]}'