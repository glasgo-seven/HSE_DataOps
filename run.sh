docker-compose up mlflow

python -m mlapp

curl -X POST "http://localhost:8000/api/v1/predict" \
     -H "Content-Type: application/json" \
     -d '{"features": [0.03, 0.05, 0.01, -0.02, 0.04, 0.03, -0.01, 0.02, 0.01, 0.05]}'

