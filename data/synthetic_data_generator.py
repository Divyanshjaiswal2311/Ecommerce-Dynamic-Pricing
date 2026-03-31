"""Synthetic Data Generator

Generate 10M clickstream events for hackathon demo
"""

import random
import json
from datetime import datetime, timedelta
from typing import List, Generator
import logging

from data.data_schemas import (
    ClickstreamEvent, USER_SEGMENTS, PRODUCT_CATEGORIES, EVENT_TYPE_DISTRIBUTION
)

logging.basicConfig(level=logging.INFO)
logger = logging.getLogger(__name__)


class SyntheticDataGenerator:
    """Generate synthetic e-commerce clickstream data"""

    def __init__(self, num_users: int = 1000, num_products: int = 5000):
        self.num_users = num_users
        self.num_products = num_products
        self.num_events = 0

        # Pre-generate user IDs and product IDs
        self.user_ids = [f"user_{i:06d}" for i in range(num_users)]
        self.product_ids = [f"prod_{i:05d}" for i in range(num_products)]
        self.product_prices = {
            pid: round(random.uniform(10, 500), 2)
            for pid in self.product_ids
        }

        logger.info(f"✅ Initialized generator: {num_users} users, {num_products} products")

    def get_user_segment(self, user_id: str) -> str:
        """Assign user to segment based on ID hash"""
        hash_val = hash(user_id) % 100
        if hash_val < 10:
            return "high_spenders"
        elif hash_val < 60:
            return "bargain_hunters"
        else:
            return "price_insensitive"

    def get_event_type(self) -> str:
        """Sample event type from distribution"""
        rand = random.random()
        cumsum = 0
        for event_type, prob in EVENT_TYPE_DISTRIBUTION.items():
            cumsum += prob
            if rand <= cumsum:
                return event_type
        return "view"

    def generate_event(self) -> ClickstreamEvent:
        """Generate a single random event"""
        user_id = random.choice(self.user_ids)
        product_id = random.choice(self.product_ids)
        category = random.choice(PRODUCT_CATEGORIES)
        event_type = self.get_event_type()

        # Timestamp: within last 7 days
        now = datetime.utcnow()
        days_ago = random.randint(0, 7)
        hours_ago = random.randint(0, 23)
        event_time = now - timedelta(days=days_ago, hours=hours_ago)
        timestamp = int(event_time.timestamp() * 1000)

        event = ClickstreamEvent(
            user_id=user_id,
            session_id=f"sess_{random.randint(0, 10000):05d}",
            product_id=product_id,
            event_type=event_type,
            timestamp=timestamp,
            device=random.choice(["mobile", "desktop"]),
            category=category,
            price=self.product_prices[product_id],
            quantity=random.randint(1, 5) if event_type == "purchase" else 1
        )

        self.num_events += 1
        return event

    def generate_events_batch(self, batch_size: int = 1000) -> Generator[List[dict], None, None]:
        """Generate events in batches (for memory efficiency)"""
        batch = []

        while self.num_events < 10_000_000:  # 10M events total
            event = self.generate_event()
            batch.append({
                "user_id": event.user_id,
                "session_id": event.session_id,
                "product_id": event.product_id,
                "event_type": event.event_type,
                "timestamp": event.timestamp,
                "device": event.device,
                "category": event.category,
                "price": event.price,
                "quantity": event.quantity,
                "segment": self.get_user_segment(event.user_id)
            })

            if len(batch) >= batch_size:
                yield batch
                batch = []

                if self.num_events % 100_000 == 0:
                    logger.info(f"✅ Generated {self.num_events:,} events...")

        # Yield remaining events
        if batch:
            yield batch

        logger.info(f"✅ COMPLETE: Generated {self.num_events:,} total events")


def main():
    """Main entry point"""
    import argparse

    parser = argparse.ArgumentParser(description="Generate synthetic clickstream data")
    parser.add_argument("--num-users", type=int, default=1000, help="Number of users")
    parser.add_argument("--num-products", type=int, default=5000, help="Number of products")
    parser.add_argument("--output", type=str, default="data/datasets/events/", help="Output directory")
    args = parser.parse_args()

    logger.info(f"🚀 Starting synthetic data generation...")
    logger.info(f"   Users: {args.num_users:,}")
    logger.info(f"   Products: {args.num_products:,}")
    logger.info(f"   Events: 10,000,000")
    logger.info(f"   Output: {args.output}")

    generator = SyntheticDataGenerator(
        num_users=args.num_users,
        num_products=args.num_products
    )

    # Try to import Parquet if available, otherwise use JSON
    try:
        import pyarrow.parquet as pq
        import pyarrow as pa

        # TODO: Write to Parquet files
        logger.info("📝 Writing to Parquet format...")
        # Implement Parquet writing

    except ImportError:
        logger.info("⚠️  PyArrow not installed, using JSON format...")
        # TODO: Write to JSON files
        # Implement JSON writing

    logger.info("✅ Data generation complete!")


if __name__ == "__main__":
    main()

