# Data Engineering - README

## Role: Data/ML Engineer

### Responsibilities
1. Generate 10M synthetic clickstream events (4 hours)
2. Build feature engineering pipeline (4 hours)
3. Train PyTorch GRU4Rec model (6 hours)
4. Provide model inference endpoint (3 hours)
5. Load features into Feast (2 hours)
6. Validate data quality (2 hours)

### Key Files to Create
```
data/
├── synthetic_data_generator.py    # Generate 10M events
├── data_schemas.py                # Event & schema definitions
├── preprocessing/
│   ├── event_processor.py         # Clean events
│   └── feature_extractor.py       # Compute features
└── models/
    ├── gru4rec_model.py           # GRU4Rec implementation
    ├── train.py                   # Training script
    └── inference.py               # Model serving
```

### Quick Start
```bash
pip install -r requirements.txt

# Generate synthetic data (10M events)
python synthetic_data_generator.py

# Train GRU4Rec model
python data/models/train.py

# Export model checkpoint
python data/models/inference.py
```

### Dataset Structure
- **events/**: Parquet files with clickstream (user_id, product_id, event_type, timestamp)
- **products/**: Product catalog (5000+ SKUs across 50 categories)
- **competitors/**: Simulated competitor prices
- **user_segments/**: Elasticity profiles (high/medium/low willingness-to-pay)

### Output
- Trained GRU4Rec checkpoint: `data/models/checkpoints/gru4rec_model.pt`
- Features for Feast: CSV with user features
- Validation metrics: CTR >25% on holdout set

