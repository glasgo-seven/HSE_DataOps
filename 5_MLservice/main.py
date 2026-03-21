from fastapi import FastAPI
from pydantic import BaseModel
import logging
import json
import time
import psycopg2
from prometheus_client import Counter, generate_latest, CONTENT_TYPE_LATEST
from starlette.responses import Response

app = FastAPI()
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)

PREDICTIONS = Counter('predictions_total', 'Total predictions')

class InputData(BaseModel):
    features: list[float]

@app.post("/api/v1/predict")
async def predict(data: InputData):
    start_time = time.time()
    result = sum(data.features)
    
    log_entry = {
        "input": data.features,
        "output": result,
        "time": start_time,
        "version": "1.0.0"
    }
    logger.info(json.dumps(log_entry))
    
    PREDICTIONS.inc()
    return {"prediction": result}

@app.get("/metrics")
async def metrics():
    return Response(generate_latest(), media_type=CONTENT_TYPE_LATEST)