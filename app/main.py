import os
from fastapi import FastAPI

app = FastAPI(title="Lab 12 Blue-Green Deployment")

@app.get("/")
def home():
    return {"message": "Blue-Green Deployment", "version": os.getenv("APP_VERSION", "v1")}

@app.get("/health")
def health():
    return {"status": "ok", "version": os.getenv("APP_VERSION", "v1")}
