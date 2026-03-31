# Feast Feature Store Configuration

## Role: Backend Engineer #1 (with Lead Coordinator)

### Responsibilities
1. Initialize Feast repository
2. Define feature schemas
3. Load features to Redis online store
4. Expose Feast client API
5. Ensure <100ms feature retrieval

### Project Structure
```
feast/
├── feature_repo/
│   ├── feature_store.yaml        # Config file
│   ├── features.py               # Feature definitions
│   └── registry/
└── scripts/
    ├── setup_feast.sh            # Initialize
    ├── load_features.py          # Load to online store
    └── test_features.py          # Validate
```

### Features to Define
1. **session_engagement_score**: Real-time engagement in current session
2. **category_affinity**: Weighted preference across product categories
3. **purchase_intent**: Probability user will purchase in current session
4. **price_sensitivity**: User's willingness-to-pay elasticity level
5. **time_of_day_preference**: Product category preference by time
6. **recent_purchase_value**: Average AOV of last 5 purchases

### Quick Start
```bash
cd feast/
feast feature-store init feature_repo
cd feature_repo

# Apply feature definitions
feast apply

# Materialize features to online store
feast materialize-incremental $(date -u +"%Y-%m-%dT%H:%M:%S")

# Test retrieval
python ../scripts/test_features.py
```

### Online Store: Redis
- Connection: `redis://localhost:6379`
- TTL: 24 hours
- Response time target: <100ms

