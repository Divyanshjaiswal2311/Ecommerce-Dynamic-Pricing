"""Data Schemas for Synthetic Events"""

from dataclasses import dataclass
from typing import Literal
from datetime import datetime


@dataclass
class ClickstreamEvent:
    """Schema for clickstream events"""
    user_id: str
    session_id: str
    product_id: str
    event_type: Literal["view", "search", "cart_add", "purchase"]
    timestamp: int  # Unix milliseconds
    device: Literal["mobile", "desktop"]
    category: str
    price: float
    quantity: int = 1


# User Segments with elasticity profiles
USER_SEGMENTS = {
    "high_spenders": {
        "elasticity": 0.10,  # 10% price sensitive
        "description": "Willing to pay premium",
        "proportion": 0.10  # 10% of users
    },
    "bargain_hunters": {
        "elasticity": 0.50,  # 50% price sensitive
        "description": "Very price sensitive",
        "proportion": 0.50  # 50% of users
    },
    "price_insensitive": {
        "elasticity": 0.05,  # 5% price sensitive
        "description": "Less price sensitive",
        "proportion": 0.40  # 40% of users
    }
}

# Product Categories
PRODUCT_CATEGORIES = [
    "electronics", "clothing", "furniture", "books", "sports",
    "home", "beauty", "food", "toys", "gardening"
]

# Event types distribution
EVENT_TYPE_DISTRIBUTION = {
    "view": 0.70,      # 70% are views
    "search": 0.15,    # 15% are searches
    "cart_add": 0.10,  # 10% are cart additions
    "purchase": 0.05   # 5% are purchases
}

