# E-Commerce Dynamic Pricing & Personalization Engine - Project Structure

## Overview
Complete folder organization for 5-person team working on 36-hour hackathon.

```
ecommerce-pricing-engine/
├── README.md
├── docker-compose.yml
├── .env.example
├── ARCHITECTURE.md
├── DEPLOYMENT.md
│
├── backend/                          # FastAPI Backend (Backend Engineers #1 & #2)
│   ├── requirements.txt
│   ├── main.py
│   ├── .env
│   ├── docker/
│   │   └── Dockerfile
│   │
│   ├── app/
│   │   ├── __init__.py
│   │   ├── config.py                 # Config management
│   │   ├── main.py                   # FastAPI app entry
│   │   │
│   │   ├── services/
│   │   │   ├── __init__.py
│   │   │   ├── feature_service.py    # Feast feature retrieval (Backend #1)
│   │   │   ├── pricing_service.py    # Dynamic pricing logic (Backend #2)
│   │   │   ├── recommendation_service.py  # GRU4Rec inference (Backend #2)
│   │   │   └── fairness_service.py   # Bias detection & fairness audit (Lead)
│   │   │
│   │   ├── api/
│   │   │   ├── __init__.py
│   │   │   ├── routes.py             # API endpoints
│   │   │   ├── v1/
│   │   │   │   ├── __init__.py
│   │   │   │   ├── pricing.py        # POST /api/v1/price-product
│   │   │   │   ├── recommendations.py # GET /api/v1/recommend/{user_id}
│   │   │   │   ├── features.py       # GET /api/v1/features/{user_id}
│   │   │   │   └── fairness.py       # GET /api/v1/fairness/audit
│   │   │
│   │   ├── models/
│   │   │   ├── __init__.py
│   │   │   ├── pricing.py            # Pydantic models for pricing
│   │   │   ├── recommendation.py     # Pydantic models for recommendations
│   │   │   └── fairness.py           # Pydantic models for fairness
│   │   │
│   │   └── utils/
│   │       ├── __init__.py
│   │       ├── kafka_consumer.py     # Kafka event consumer (Backend #1)
│   │       ├── feast_client.py       # Feast feature store client (Backend #1)
│   │       └── logger.py             # Logging utility
│   │
│   └── tests/
│       ├── __init__.py
│       ├── test_pricing.py
│       ├── test_recommendations.py
│       └── test_fairness.py
│
├── data/                             # Data Engineering & ML (Data/ML Engineer)
│   ├── requirements.txt              # PyTorch, numpy, pandas, faker, etc.
│   ├── synthetic_data_generator.py   # Generate 10M events
│   ├── data_schemas.py               # Event schema definitions
│   │
│   ├── datasets/
│   │   ├── events/                   # Clickstream events (Parquet)
│   │   ├── products/                 # Product catalog (CSV/Parquet)
│   │   ├── competitors/              # Competitor prices (CSV/Parquet)
│   │   └── user_segments/            # User elasticity profiles (JSON)
│   │
│   ├── preprocessing/
│   │   ├── __init__.py
│   │   ├── event_processor.py        # Clean & transform events
│   │   └── feature_extractor.py      # Feature engineering
│   │
│   └── models/
│       ├── __init__.py
│       ├── gru4rec_model.py          # GRU4Rec PyTorch implementation
│       ├── train.py                  # Model training script
│       ├── inference.py              # Model inference
│       └── checkpoints/              # Saved models
│
├── feast/                            # Feature Store Configuration
│   ├── requirements.txt
│   ├── feature_repo/
│   │   ├── feature_store.yaml        # Feast config
│   │   ├── features.py               # Feature definitions
│   │   ├── registry/                 # Feature registry
│   │   └── data/
│   │       └── online_store/         # Redis online store
│   │
│   └── scripts/
│       ├── setup_feast.sh            # Initialize Feast
│       ├── load_features.py          # Load features to online store
│       └── test_features.py          # Test feature retrieval
│
├── kafka/                            # Kafka Configuration (Backend #1)
│   ├── docker-compose.yml            # Kafka single-broker setup
│   ├── topics/
│   │   └── clickstream-events.yaml   # Topic configuration
│   │
│   └── scripts/
│       ├── create_topics.sh
│       ├── produce_events.py         # Produce synthetic events to Kafka
│       └── monitor_topics.sh
│
├── frontend/                         # React/Next.js Dashboard (Frontend Engineer)
│   ├── package.json
│   ├── next.config.js
│   ├── tsconfig.json
│   ├── .env.local.example
│   ├── public/
│   │   └── favicon.ico
│   │
│   ├── src/
│   │   ├── pages/
│   │   │   ├── index.tsx             # Home page
│   │   │   ├── dashboard.tsx         # Main dashboard
│   │   │   ├── _app.tsx              # App wrapper
│   │   │   └── _document.tsx         # Document wrapper
│   │   │
│   │   ├── components/
│   │   │   ├── PricingHeatmap.tsx    # Real-time pricing visualization
│   │   │   ├── FairnessScorecard.tsx # Fairness metrics
│   │   │   ├── ABTestComparison.tsx  # A/B test toggle & metrics
│   │   │   ├── EventStream.tsx       # Live Kafka event feed
│   │   │   ├── RevenueImpact.tsx     # Revenue uplift display
│   │   │   └── Layout.tsx            # Common layout
│   │   │
│   │   ├── hooks/
│   │   │   ├── useFetchFeatures.ts
│   │   │   ├── useLiveUpdates.ts     # WebSocket hook
│   │   │   └── usePricing.ts
│   │   │
│   │   ├── services/
│   │   │   ├── api.ts                # API client (fetch/axios)
│   │   │   └── websocket.ts          # WebSocket client
│   │   │
│   │   ├── styles/
│   │   │   ├── globals.css
│   │   │   └── dashboard.module.css
│   │   │
│   │   └── utils/
│   │       ├── formatters.ts
│   │       └── calculations.ts
│   │
│   └── public/
│       └── assets/
│
├── docs/                             # Documentation (Lead Coordinator)
│   ├── ARCHITECTURE.md               # System design & data flow
│   ├── API_DOCS.md                   # API endpoint documentation
│   ├── SETUP_GUIDE.md                # Local development setup
│   ├── TEAM_ROLES.md                 # 5-person team allocation
│   ├── DEPLOYMENT.md                 # Deployment instructions
│   ├── EVALUATION_METRICS.md         # Success criteria
│   ├── SYNC_SCHEDULE.md              # 4-hour sync checkpoints
│   └── diagrams/
│       ├── architecture.png
│       ├── data_flow.png
│       └── dashboard_mockup.png
│
├── scripts/                          # Utility Scripts
│   ├── setup_env.sh                  # Initialize entire environment
│   ├── start_all.sh                  # Start all services
│   ├── stress_test.py                # Load testing (10M events)
│   ├── benchmark_latency.py          # Measure end-to-end latency
│   └── generate_demo_data.py         # Quick demo data generation
│
└── .github/
    ├── workflows/
    │   ├── ci.yml                    # CI/CD pipeline
    │   └── test.yml                  # Automated tests
    └── CONTRIBUTING.md
```

---

## Key Files Descriptions

### Configuration Files
- **docker-compose.yml**: Single file to spin up Kafka + Postgres (Feast registry) + Redis (online store)
- **.env.example**: Template for all environment variables
- **requirements.txt** (per folder): Python dependencies for each module

### Backend Services (FastAPI)
- **services/**: Business logic for pricing, recommendations, features, fairness
- **api/routes/**: REST endpoints consumed by frontend
- **models/**: Pydantic request/response schemas
- **utils/**: Kafka consumer, Feast client, logging

### Data Pipeline (PyTorch, Pandas)
- **synthetic_data_generator.py**: Create 10M events for demo
- **data_schemas.py**: Define event structure
- **preprocessing/**: Data cleaning & feature engineering
- **models/gru4rec_model.py**: GRU4Rec training & inference

### Feast Feature Store
- **feature_repo/**: Feast configuration with feature definitions
- **scripts/setup_feast.sh**: Initialize feature store
- **scripts/load_features.py**: Populate online store (Redis)

### Kafka Infrastructure (Backend #1)
- **docker-compose.yml**: Single-broker Kafka setup
- **scripts/produce_events.py**: Feed synthetic events into topic
- **Kafka consumer**: Integrated in backend (app/utils/kafka_consumer.py)

### Frontend (React/Next.js)
- **pages/**: Next.js page routes
- **components/**: Reusable UI components (heatmap, fairness, A/B test)
- **hooks/**: React hooks for data fetching & WebSocket
- **services/**: API client + WebSocket connection

### Documentation (Lead Coordinator)
- **ARCHITECTURE.md**: System design & sequence diagrams
- **API_DOCS.md**: All endpoint specifications
- **SETUP_GUIDE.md**: Local dev environment setup (5 steps)
- **SYNC_SCHEDULE.md**: 4-hour sync checkpoints (0, 4, 8, 12, 16, 20, 24, 28, 32, 35)

---

## File Generation by Role

| Role | Primary Files | Secondary Files |
|------|---------------|-----------------|
| **Backend #1** | `backend/utils/kafka_consumer.py`, `backend/utils/feast_client.py`, `backend/services/feature_service.py`, `feast/feature_repo/features.py` | `backend/api/v1/features.py`, `kafka/scripts/produce_events.py` |
| **Backend #2** | `backend/services/pricing_service.py`, `backend/services/recommendation_service.py`, `backend/api/v1/pricing.py`, `backend/api/v1/recommendations.py` | `backend/models/pricing.py`, `data/models/gru4rec_model.py` |
| **Data/ML** | `data/synthetic_data_generator.py`, `data/models/gru4rec_model.py`, `data/preprocessing/feature_extractor.py` | `data/datasets/`, `feast/scripts/load_features.py` |
| **Frontend** | `frontend/src/components/PricingHeatmap.tsx`, `frontend/src/components/FairnessScorecard.tsx`, `frontend/src/pages/dashboard.tsx` | `frontend/src/services/api.ts`, `frontend/src/hooks/useLiveUpdates.ts` |
| **You (Lead)** | `backend/services/fairness_service.py`, `docs/ARCHITECTURE.md`, `docs/SETUP_GUIDE.md`, `scripts/benchmark_latency.py` | Integration of all services, end-to-end testing |

---

## Next Steps

1. **Review this structure** with your 5-person team
2. **Assign primary files** to each team member per the table above
3. **Create the folder structure** (I'll do this in next step)
4. **Start implementation** in parallel (each person on their primary files)
5. **Sync every 4 hours** using SYNC_SCHEDULE.md checkpoints

Ready for me to scaffold all these folders and placeholder files?

