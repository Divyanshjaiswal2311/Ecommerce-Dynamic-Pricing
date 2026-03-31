# Kafka Setup & Configuration

## Role: Backend Engineer #1

### Responsibilities
1. Deploy single-broker Kafka (Docker Compose)
2. Create `clickstream-events` topic
3. Produce synthetic events to Kafka
4. Monitor topic for ingestion rate
5. Ensure throughput >100K events/sec

### Quick Start
```bash
# Start Kafka (single broker)
docker-compose up -d

# Create topic
bash scripts/create_topics.sh

# Produce synthetic events
python scripts/produce_events.py

# Monitor in real-time
bash scripts/monitor_topics.sh
```

### Topic Configuration
- **Topic**: `clickstream-events`
- **Partitions**: 3 (for parallelism)
- **Replication Factor**: 1 (single broker)
- **Retention**: 24 hours

### Event Schema
```json
{
  "user_id": "string",
  "session_id": "string",
  "product_id": "string",
  "event_type": "view|search|cart_add|purchase",
  "timestamp": "long (unix ms)",
  "device": "mobile|desktop",
  "category": "string",
  "price": "float"
}
```

### Files to Create
- `scripts/create_topics.sh` - Topic creation
- `scripts/produce_events.py` - Event producer (syncs with data generator)
- `scripts/monitor_topics.sh` - Monitor consumer lag
- `docker-compose.yml` - Kafka container config

