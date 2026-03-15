from fastapi import FastAPI
from pydantic import BaseModel
import mlflow.sklearn
import logging

mlflow.set_tracking_uri("http://localhost:5000")

app = FastAPI()
model = None

class PatientData(BaseModel):
    features: list[float]

@app.on_event("startup")
async def load_model():
    global model
    model_uri = "models:/diabetes/latest"
    try:
        model = mlflow.sklearn.load_model(model_uri)
    except Exception as e:
        logging.error(f"Failed to load model: {e}")
        raise

@app.post("/api/v1/predict")
async def predict(data: PatientData):
    if len(data.features) != 10:
        return {"error": "Expected 10 features"}
    
    import numpy as np
    prediction = model.predict([data.features])[0]
    return {"predict": float(prediction)}