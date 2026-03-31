"""Configuration Management"""

import os
from pydantic_settings import BaseSettings
from typing import Optional


class Settings(BaseSettings):
    """Application settings from environment variables"""

    # API
    API_PORT: int = int(os.getenv("API_PORT", 8000))
    API_HOST: str = os.getenv("API_HOST", "0.0.0.0")
    DEBUG: bool = os.getenv("DEBUG", "False").lower() == "true"
    LOG_LEVEL: str = os.getenv("LOG_LEVEL", "INFO")

    # Kafka
    KAFKA_BROKER: str = os.getenv("KAFKA_BROKER", "localhost:9092")
    KAFKA_TOPIC: str = os.getenv("KAFKA_TOPIC", "clickstream-events")

    # Redis (Online Store & Caching)
    REDIS_URL: str = os.getenv("REDIS_URL", "redis://localhost:6379")
    REDIS_TTL: int = int(os.getenv("REDIS_TTL", 86400))  # 24 hours

    # PostgreSQL (Feast Registry)
    POSTGRES_URL: str = os.getenv("POSTGRES_URL", "postgresql://feast:feast@localhost:5432/feast")

    # Feast
    FEAST_REPO_PATH: str = os.getenv("FEAST_REPO_PATH", "./feast/feature_repo")

    # Models
    MODEL_PATH: str = os.getenv("MODEL_PATH", "./data/models/checkpoints/gru4rec_model.pt")

    # Pricing Engine
    MIN_MARGIN: float = float(os.getenv("MIN_MARGIN", 0.20))
    MAX_DISCOUNT: float = float(os.getenv("MAX_DISCOUNT", 0.30))
    PRICE_PARITY_THRESHOLD: float = float(os.getenv("PRICE_PARITY_THRESHOLD", 0.10))

    # Fairness
    FAIRNESS_VARIANCE_THRESHOLD: float = float(os.getenv("FAIRNESS_VARIANCE_THRESHOLD", 0.05))

    class Config:
        env_file = ".env"
        case_sensitive = True


# Load settings
settings = Settings()

