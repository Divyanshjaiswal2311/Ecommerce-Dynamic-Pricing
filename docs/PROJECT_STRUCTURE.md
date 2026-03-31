# Complete Project Structure Summary

## 📁 Full Directory Tree

```
ecommerce-pricing-engine/
│
├── 📄 README.md                        # Main project overview & quick start
├── 📄 PROJECT_STRUCTURE.md             # This file (structure guide)
├── 📄 docker-compose.yml               # Single-file orchestration (Kafka + Redis + Postgres + Backend + Frontend)
├── 📄 .env.example                     # Environment variables template
│
├── 📂 backend/                         # FastAPI Backend (Backend Engineers #1 & #2)
│   ├── 📄 README.md                    # Backend setup guide
│   ├── 📄 requirements.txt             # Python dependencies
│   ├── 📄 main.py                      # FastAPI app entry point (STUB)
│   ├── 📄 .env                         # Filled from .env.example
│   │
│   ├── 📂 docker/
│   │   └── 📄 Dockerfile              # Backend container image
│   │
│   ├── 📂 app/
│   │   ├── 📄 __init__.py
│   │   ├── 📄 config.py               # Configuration management
│   │   ├── 📄 main.py                 # FastAPI app setup
│   │   │
│   │   ├── 📂 services/               # Business logic
│   │   │   ├── 📄 __init__.py
│   │   │   ├── 📄 feature_service.py       # Feast feature retrieval (Backend #1)
│   │   │   ├── 📄 pricing_service.py       # Dynamic pricing logic (Backend #2)
│   │   │   ├── 📄 recommendation_service.py # GRU4Rec inference (Backend #2)
│   │   │   └── 📄 fairness_service.py      # Bias detection (Lead)
│   │   │
│   │   ├── 📂 api/                   # API routes
│   │   │   ├── 📄 __init__.py
│   │   │   ├── 📄 routes.py           # Main router
│   │   │   │
│   │   │   └── 📂 v1/                # API v1 endpoints
│   │   │       ├── 📄 __init__.py
│   │   │       ├── 📄 pricing.py      # POST /api/v1/price-product
│   │   │       ├── 📄 recommendations.py # GET /api/v1/recommend/{user_id}
│   │   │       ├── 📄 features.py     # GET /api/v1/features/{user_id}
│   │   │       └── 📄 fairness.py     # GET /api/v1/fairness/audit
│   │   │
│   │   ├── 📂 models/                # Pydantic schemas
│   │   │   ├── 📄 __init__.py
│   │   │   ├── 📄 pricing.py          # Pricing request/response models
│   │   │   ├── 📄 recommendation.py   # Recommendation models
│   │   │   └── 📄 fairness.py         # Fairness audit models
│   │   │
│   │   └── 📂 utils/
│   │       ├── 📄 __init__.py
│   │       ├── 📄 kafka_consumer.py   # Kafka event consumer (Backend #1)
│   │       ├── 📄 feast_client.py     # Feast feature store client (Backend #1)
│   │       └── 📄 logger.py           # Logging utility
│   │
│   └── 📂 tests/
│       ├── 📄 __init__.py
│       ├── 📄 test_pricing.py
│       ├── 📄 test_recommendations.py
│       └── 📄 test_fairness.py
│
├── 📂 data/                            # Data & ML (Data/ML Engineer)
│   ├── 📄 README.md                    # Data engineering guide
│   ├── 📄 requirements.txt             # Python dependencies (PyTorch, Pandas, Faker)
│   │
│   ├── 📂 datasets/
│   │   ├── 📂 events/                 # Clickstream events (Parquet)
│   │   │   └── 📄 events_part1.parquet (generated 10M events)
│   │   │
│   │   ├── 📂 products/               # Product catalog
│   │   │   └── 📄 products.csv        # 5000 SKUs, 50 categories
│   │   │
│   │   ├── 📂 competitors/            # Competitor pricing
│   │   │   └── 📄 competitor_prices.csv
│   │   │
│   │   └── 📂 user_segments/          # Elasticity profiles
│   │       └── 📄 segments.json       # high/medium/low elasticity
│   │
│   ├── 📄 synthetic_data_generator.py # Main script: generates 10M events (2 hours)
│   ├── 📄 data_schemas.py             # Event schema definitions
│   │
│   ├── 📂 preprocessing/
│   │   ├── 📄 __init__.py
│   │   ├── 📄 event_processor.py      # Data cleaning
│   │   └── 📄 feature_extractor.py    # Feature engineering
│   │
│   └── 📂 models/
│       ├── 📄 __init__.py
│       ├── 📄 gru4rec_model.py        # GRU4Rec PyTorch implementation
│       ├── 📄 train.py                # Training script (5 epochs)
│       ├── 📄 inference.py            # Model inference script
│       │
│       └── 📂 checkpoints/
│           └── 📄 gru4rec_model.pt    # Saved model checkpoint
│
├── 📂 feast/                           # Feature Store (Backend #1 + Lead)
│   ├── 📄 README.md                    # Feast setup guide
│   ├── 📄 requirements.txt             # Feast dependencies
│   │
│   ├── 📂 feature_repo/
│   │   ├── 📄 feature_store.yaml       # Feast config (Redis online store)
│   │   ├── 📄 features.py              # Feature definitions
│   │   │
│   │   ├── 📂 registry/
│   │   │   └── 📄 registry.db          # Feature registry (SQLite/Postgres)
│   │   │
│   │   └── 📂 data/
│   │       └── 📂 online_store/        # Redis online store data
│   │
│   └── 📂 scripts/
│       ├── 📄 setup_feast.sh           # Initialize Feast
│       ├── 📄 load_features.py         # Load features to online store
│       └── 📄 test_features.py         # Validate feature retrieval
│
├── 📂 kafka/                           # Event Streaming (Backend #1)
│   ├── 📄 README.md                    # Kafka setup guide
│   │
│   ├── 📂 topics/
│   │   └── 📄 clickstream-events.yaml  # Topic config (3 partitions)
│   │
│   └── 📂 scripts/
│       ├── 📄 create_topics.sh         # Create topics
│       ├── 📄 produce_events.py        # Stream synthetic events to Kafka
│       └── 📄 monitor_topics.sh        # Monitor consumer lag
│
├── 📂 frontend/                        # React/Next.js Dashboard (Frontend Engineer)
│   ├── 📄 README.md                    # Frontend setup guide
│   ├── 📄 package.json                 # Node dependencies
│   ├── 📄 next.config.js               # Next.js config
│   ├── 📄 tsconfig.json                # TypeScript config
│   ├── 📄 .env.local.example           # Frontend env vars
│   ├── 📄 Dockerfile                   # Frontend container
│   │
│   ├── 📂 public/
│   │   └── 📂 assets/                  # Images, icons
│   │
│   └── 📂 src/
│       ├── 📂 pages/
│       │   ├── 📄 index.tsx            # Home page
│       │   ├── 📄 dashboard.tsx        # Main dashboard
│       │   ├── 📄 _app.tsx             # App wrapper
│       │   └── 📄 _document.tsx        # Document wrapper
│       │
│       ├── 📂 components/
│       │   ├── 📄 PricingHeatmap.tsx    # Real-time pricing grid
│       │   ├── 📄 FairnessScorecard.tsx # Bias detection metrics
│       │   ├── 📄 ABTestComparison.tsx  # A/B test toggle
│       │   ├── 📄 EventStream.tsx       # Live event feed
│       │   ├── 📄 RevenueImpact.tsx     # ROI display
│       │   └── 📄 Layout.tsx            # Common layout
│       │
│       ├── 📂 hooks/
│       │   ├── 📄 useFetchFeatures.ts
│       │   ├── 📄 useLiveUpdates.ts    # WebSocket hook
│       │   └── 📄 usePricing.ts
│       │
│       ├── 📂 services/
│       │   ├── 📄 api.ts               # API client (axios)
│       │   └── 📄 websocket.ts         # WebSocket client
│       │
│       ├── 📂 styles/
│       │   ├── 📄 globals.css
│       │   └── 📄 dashboard.module.css
│       │
│       └── 📂 utils/
│           ├── 📄 formatters.ts
│           └── 📄 calculations.ts
│
├── 📂 docs/                            # Documentation (Lead Coordinator)
│   ├── 📄 README.md                    # Docs overview
│   ├── 📄 ARCHITECTURE.md              # System design & data flow (25 pages)
│   ├── 📄 API_DOCS.md                  # Endpoint specifications (STUB)
│   ├── 📄 SETUP_GUIDE.md               # Local dev setup (STUB)
│   ├── 📄 TEAM_ROLES.md                # 5-person role breakdown (25 pages)
│   ├── 📄 SYNC_SCHEDULE.md             # 4-hour checkpoints (30 pages)
│   ├── 📄 DEPLOYMENT.md                # Deployment guide (STUB)
│   ├── 📄 EVALUATION_METRICS.md        # Success criteria (STUB)
│   │
│   └── 📂 diagrams/
│       ├── 📄 architecture.png         # System diagram (generated)
│       ├── 📄 data_flow.png            # Data pipeline diagram
│       └── 📄 dashboard_mockup.png     # UI mockup
│
├── 📂 scripts/                         # Utility Scripts
│   ├── 📄 setup_env.sh                 # Initialize environment
│   ├── 📄 start_all.sh                 # Start all services
│   ├── 📄 stress_test.py               # Load test (10M events)
│   ├── 📄 benchmark_latency.py         # Measure e2e latency
│   └── 📄 generate_demo_data.py        # Quick demo data
│
└── 📂 .github/
    ├── 📂 workflows/
    │   ├── 📄 ci.yml                   # CI/CD pipeline (STUB)
    │   └── 📄 test.yml                 # Automated tests (STUB)
    └── 📄 CONTRIBUTING.md              # Contribution guide
```

---

## 🎯 Key Files by Role

### Backend Engineer #1 (Kafka & Feature Store)
**Owns these files:**
```
backend/utils/kafka_consumer.py      ← Main focus
backend/utils/feast_client.py        ← Main focus
backend/services/feature_service.py  ← Main focus
backend/api/v1/features.py           ← Main focus
feast/feature_repo/features.py       ← Main focus
kafka/scripts/produce_events.py
kafka/scripts/create_topics.sh
kafka/topics/clickstream-events.yaml
```

### Backend Engineer #2 (Pricing & Recommendations)
**Owns these files:**
```
backend/services/pricing_service.py       ← Main focus
backend/services/recommendation_service.py ← Main focus
backend/api/v1/pricing.py                  ← Main focus
backend/api/v1/recommendations.py          ← Main focus
backend/models/pricing.py
backend/models/recommendation.py
data/models/inference.py
```

### Data/ML Engineer (Synthetic Data & GRU4Rec)
**Owns these files:**
```
data/synthetic_data_generator.py     ← Main focus
data/models/gru4rec_model.py         ← Main focus
data/models/train.py                  ← Main focus
data/preprocessing/feature_extractor.py
data/data_schemas.py
data/datasets/events/
data/models/checkpoints/gru4rec_model.pt
```

### Frontend Engineer (React/Next.js Dashboard)
**Owns these files:**
```
frontend/src/pages/dashboard.tsx              ← Main focus
frontend/src/components/PricingHeatmap.tsx   ← Main focus
frontend/src/components/FairnessScorecard.tsx ← Main focus
frontend/src/components/ABTestComparison.tsx  ← Main focus
frontend/src/components/EventStream.tsx
frontend/src/components/RevenueImpact.tsx
frontend/src/services/api.ts
frontend/src/hooks/useLiveUpdates.ts
frontend/package.json
```

### You (Tech Lead)
**Owns these files:**
```
backend/services/fairness_service.py       ← Main focus
backend/api/v1/fairness.py                  ← Main focus
docs/ARCHITECTURE.md                        ← Main focus
docs/TEAM_ROLES.md                          ← Main focus
docs/SYNC_SCHEDULE.md                       ← Main focus
scripts/benchmark_latency.py
scripts/stress_test.py
docker-compose.yml (validation)
```

---

## 📋 File Status Checklist

### Created & Ready ✅
- ✅ `README.md` – Main overview
- ✅ `PROJECT_STRUCTURE.md` – This guide
- ✅ `docker-compose.yml` – Service orchestration
- ✅ `.env.example` – Environment template
- ✅ `docs/ARCHITECTURE.md` – Full system design
- ✅ `docs/TEAM_ROLES.md` – Role breakdown
- ✅ `docs/SYNC_SCHEDULE.md` – 4-hour checkpoints
- ✅ `backend/README.md` – Backend setup
- ✅ `backend/requirements.txt` – Backend dependencies
- ✅ `data/README.md` – Data engineering guide
- ✅ `data/requirements.txt` – ML dependencies
- ✅ `feast/README.md` – Feature store guide
- ✅ `feast/requirements.txt` – Feast dependencies
- ✅ `kafka/README.md` – Kafka setup
- ✅ `frontend/README.md` – Frontend guide
- ✅ `frontend/package.json` – Node dependencies

### To Be Created (Implementation Phase)
- ⬜ `backend/main.py` – FastAPI app (Backend #1 & #2)
- ⬜ `backend/app/config.py` – Configuration
- ⬜ `backend/app/services/*.py` – Business logic (Backend #1 & #2)
- ⬜ `backend/api/v1/*.py` – API endpoints (Backend #1 & #2)
- ⬜ `backend/utils/*.py` – Kafka & Feast clients (Backend #1)
- ⬜ `data/synthetic_data_generator.py` – Generate 10M events (Data/ML)
- ⬜ `data/models/gru4rec_model.py` – GRU4Rec model (Data/ML)
- ⬜ `data/models/train.py` – Training script (Data/ML)
- ⬜ `feast/feature_repo/features.py` – Feature definitions (Backend #1)
- ⬜ `frontend/src/pages/*.tsx` – Pages (Frontend)
- ⬜ `frontend/src/components/*.tsx` – Components (Frontend)
- ⬜ `frontend/src/services/*.ts` – API client (Frontend)

---

## 🚀 Quick Start for Team

### 1. **Clone the Repo & Explore Structure**
```bash
cd ecommerce-pricing-engine/
# Read this file to understand folders

# Each person reads their role's README
Backend #1: cat backend/README.md
Backend #2: cat backend/README.md
Data/ML:    cat data/README.md
Frontend:   cat frontend/README.md
Lead:       cat docs/TEAM_ROLES.md
```

### 2. **Set Up Environment**
```bash
cp .env.example .env
# Each person opens their role's requirements.txt and installs locally

# Backend: pip install -r backend/requirements.txt
# Data/ML: pip install -r data/requirements.txt
# Feast:   pip install -r feast/requirements.txt
# Frontend: npm install
```

### 3. **Start Docker Services (All)**
```bash
docker-compose up -d
# Waits for Kafka, Redis, Postgres to start (~30 sec)

docker-compose ps  # Verify all running
```

### 4. **First Sync (Hour 0)**
- Read `docs/SYNC_SCHEDULE.md` – understand 36-hour timeline
- Review `docs/ARCHITECTURE.md` – understand data flow
- Confirm roles & primary files per `docs/TEAM_ROLES.md`

### 5. **Start Your Work (Parallel)**
- **Backend #1**: Start `backend/utils/kafka_consumer.py`
- **Backend #2**: Start `backend/services/pricing_service.py`
- **Data/ML**: Start `data/synthetic_data_generator.py`
- **Frontend**: Start `frontend/src/pages/dashboard.tsx`
- **Lead**: Monitor all, ensure integration

---

## 📅 Recommended File Creation Order

| Hour | Owner | File | Reason |
|------|-------|------|--------|
| 1–2 | Data/ML | `data/synthetic_data_generator.py` | Need data ASAP |
| 1–2 | Backend #1 | `backend/utils/kafka_consumer.py` | Set up Kafka early |
| 1–2 | Backend #1 | `kafka/scripts/create_topics.sh` | Before producing events |
| 2–3 | Data/ML | `data/models/gru4rec_model.py` | Start training early |
| 2–3 | Backend #1 | `backend/utils/feast_client.py` | Depend on Kafka |
| 3–6 | Backend #1 | `backend/services/feature_service.py` | Build on consumers |
| 3–6 | Backend #1 | `feast/feature_repo/features.py` | Define schemas |
| 6–10 | Backend #2 | `backend/services/pricing_service.py` | Core algorithm |
| 6–10 | Lead | `backend/services/fairness_service.py` | Build on pricing |
| 8–12 | Backend #2 | `backend/services/recommendation_service.py` | Depend on features |
| 12–18 | Frontend | `frontend/src/components/PricingHeatmap.tsx` | Start UI components |
| 18–22 | Lead | `docs/ARCHITECTURE.md` | Finalize design doc |
| 28–35 | Lead | `docs/SYNC_SCHEDULE.md` | Document checkpoints |

---

## ✅ Success Criteria (File Completeness)

**By Hour 6**: All skeleton files created, project compilable
**By Hour 12**: All services have working endpoints (hardcoded responses OK)
**By Hour 20**: All services integrated, real data flowing
**By Hour 28**: All features implemented, ready for demo
**By Hour 35**: Documentation complete, demo script ready

---

## 🎓 Learning Resources (Per Role)

### Backend #1 (Kafka + Feast)
- Kafka Python client: https://kafka-python.readthedocs.io/
- Feast docs: https://feast.dev/
- FastAPI: https://fastapi.tiangolo.com/

### Backend #2 (Pricing + Recommendations)
- FastAPI: https://fastapi.tiangolo.com/
- Pydantic: https://docs.pydantic.dev/
- PyTorch: https://pytorch.org/

### Data/ML (Synthetic Data + GRU4Rec)
- PyTorch GRU: https://pytorch.org/docs/stable/generated/torch.nn.GRU.html
- Faker: https://faker.readthedocs.io/
- Pandas: https://pandas.pydata.org/docs/

### Frontend (React + Dashboard)
- Next.js: https://nextjs.org/docs
- React Hooks: https://react.dev/reference/react/hooks
- Recharts: https://recharts.org/

### Lead (Integration + Fairness)
- Docker Compose: https://docs.docker.com/compose/
- System design: https://www.educative.io/courses/grokking-system-design-interview

---

## 🆘 Troubleshooting by Folder

| Issue | Check |
|-------|-------|
| Kafka not starting | `docker-compose logs kafka` |
| Redis connection error | `docker-compose logs redis` |
| Feast registry not found | `cd feast/feature_repo && feast apply` |
| Python import errors | `pip install -r requirements.txt` |
| Port already in use | `lsof -i :8000` or `lsof -i :3000` |
| Docker network issues | `docker network ls` and `docker inspect ecommerce-network` |

---

**Everything is ready. Let your team dive in! 🚀**

