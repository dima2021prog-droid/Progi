from __future__ import annotations

import os
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from pydantic import BaseModel

APP_NAME = "TENGRI VPN API"
APP_VERSION = "0.1.0"

app = FastAPI(title=APP_NAME, version=APP_VERSION)

# Restrict this list in production to the actual Android/Web client origins.
allowed_origins = [
    origin.strip()
    for origin in os.getenv("CORS_ORIGINS", "").split(",")
    if origin.strip()
]
if allowed_origins:
    app.add_middleware(
        CORSMiddleware,
        allow_origins=allowed_origins,
        allow_credentials=False,
        allow_methods=["GET", "POST"],
        allow_headers=["Authorization", "Content-Type"],
    )

PLANS = [
    {"id": "m1", "duration_days": 30, "price": 149, "currency": "RUB"},
    {"id": "m3", "duration_days": 90, "price": 399, "currency": "RUB"},
    {"id": "m6", "duration_days": 180, "price": 699, "currency": "RUB"},
    {"id": "m12", "duration_days": 365, "price": 1199, "currency": "RUB"},
]

class HealthResponse(BaseModel):
    status: str
    service: str
    version: str

@app.get("/health", response_model=HealthResponse)
async def health() -> HealthResponse:
    return HealthResponse(status="ok", service=APP_NAME, version=APP_VERSION)

@app.get("/api/v1/plans")
async def get_plans() -> dict:
    return {"plans": PLANS}

@app.get("/")
async def root() -> dict:
    return {"service": APP_NAME, "docs": "/docs", "health": "/health"}
