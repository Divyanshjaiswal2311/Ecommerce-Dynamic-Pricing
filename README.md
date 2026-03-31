# Main Project README

# E-Commerce Dynamic Pricing & Personalization Engine

## Overview
A real-time dynamic pricing and personalization system using Apache Kafka, FastAPI, PyTorch, Feast, and React/Next.js. Detects demand patterns, adjusts prices in real-time, provides personalized recommendations, and ensures fair pricing across user segments.

## Quick Start

### Prerequisites
- Docker & Docker Compose
- Python 3.10+
- Node.js 18+
- Git

### 1. Clone & Setup
```bash
git clone <repo>
cd ecommerce-pricing-engine
cp .env.example .env
```

### 2. Start All Services
```bash
docker-compose up -d
```

### 3. Initialize Feast Feature Store
```bash
cd feast/feature_repo
feast apply
cd ../..
```

### 4. Generate Synthetic Data
```bash
cd data
python synthetic_data_generator.py
cd ..
```

### 5. Produce Events to Kafka
```bash
cd kafka/scripts
python produce_events.py
cd ../..
```

### 6. Run Backend
```bash
cd backend
pip install -r requirements.txt
python main.py
```

### 7. Run Frontend
```bash
cd frontend
npm install
npm run dev
```

### 8. Access Dashboard
- Dashboard: http://localhost:3000
- API Docs: http://localhost:8000/docs

## Architecture

```
┌─────────────────────────────────────────────────────────────┐
│                   Synthetic Data (10M Events)               │
└────────────────────────┬────────────────────────────────────┘
                         ↓
┌─────────────────────────────────────────────────────────────┐
│           Apache Kafka: clickstream-events                  │
│         (Real-time event streaming, 100K+ events/sec)       │
└────────────────────────┬────────────────────────────────────┘
                         ↓
┌──────────────────────────────────────────────────────────────┐
│              FastAPI Backend Services                        │
├──────────────────────────────────────────────────────────────┤
│ ┌────────────────┐  ┌────────────────┐  ┌──────────────────┐│
│ │ Feature Store  │  │ Pricing Engine │  │ Recommendation   ││
│ │ (Kafka→Feast)  │  │ (Multi-factor) │  │ Service (GRU4Rec)││
│ └────────────────┘  └────────────────┘  └──────────────────┘│
│         ↓                    ↓                    ↓           │
│      Feast (Redis)     Fairness Audit      Model Inference   │
└──────────────────┬───────────────┬───────────────┬───────────┘
                   ↓               ↓               ↓
┌─────────────────────────────────────────────────────────────┐
│         React/Next.js Dashboard (Real-time UI)              │
├─────────────────────────────────────────────────────────────┤
│ • Pricing Heatmap (color-coded price changes)               │
│ • Fairness Scorecard (bias detection)                       │
│ • A/B Test Comparison (strategy metrics)                    │
│ • Revenue Impact (est. uplift)                              │
│ • Event Stream (live Kafka events)                          │
└─────────────────────────────────────────────────────────────┘
```

## Team Roles & Responsibilities

| Role | Primary Tasks | Key Deliverables |
|------|--------------|------------------|
| **Backend #1** | Kafka consumer, Feast integration | Feature API (<100ms) |
| **Backend #2** | Pricing engine, recommendations API | Price & rec endpoints |
| **Data/ML** | Synthetic data, GRU4Rec training | 10M events, trained model |
| **Frontend** | Dashboard, components | 3 dashboards (heatmap, fairness, A/B) |
| **Lead** | Architecture, integration, demo | E2E testing, demo script |

## Key Features

### 1. Real-Time Feature Computation
- Kafka consumer ingests clickstream events
- Features computed: engagement_score, category_affinity, purchase_intent, price_sensitivity
- Stored in Feast with Redis online store
- Retrieval latency: <100ms

### 2. Dynamic Pricing Algorithm
- **Demand velocity**: Views/purchases in last 5 min
- **Inventory risk**: Discount if stock critical
- **Competitor parity**: Max +10% price constraint
- **Segment elasticity**: Per-segment willingness-to-pay
- **Business rules**: Min 20% margin, max 30% discount
- Pricing decision latency: <150ms

### 3. GRU4Rec Recommendations
- Session-aware model (PyTorch)
- Input: product sequence + contextual features
- Output: top-5 recommendations with purchase probability
- Recommendation accuracy: >25% CTR on holdout set

### 4. Fairness & Transparency
- Audit pricing decisions: detect >5% variance across segments
- No demographic discrimination
- Price explanation: show users why they see a price
- Fairness score: >99% of prices passing audit

### 5. A/B Testing Framework
- Toggle between 2 pricing strategies (aggressive vs. conservative)
- Compare: conversion rate, AOV, profit margin
- Show estimated revenue uplift (5-10%)

## Evaluation Criteria (Success Metrics)

| Metric | Target | Status |
|--------|--------|--------|
| Latency (event→pricing) | <200ms | TBD |
| Throughput | >100K events/sec | TBD |
| Recommendation CTR | >25% | TBD |
| Pricing fairness | <5% variance | TBD |
| Revenue uplift | 5-10% AOV | TBD |
| Code quality | Well-documented | TBD |
| Demo | Smooth, no crashes | TBD |

## Project Structure

```
ecommerce-pricing-engine/
├── backend/                  # FastAPI services
├── data/                     # ML & data engineering
├── feast/                    # Feature store config
├── kafka/                    # Event streaming setup
├── frontend/                 # React/Next.js dashboard
├── docs/                     # Architecture & guides
├── scripts/                  # Utility scripts
├── docker-compose.yml        # Service orchestration
├── .env.example              # Environment template
└── README.md                 # This file
```

## 36-Hour Timeline

| Hours | Tasks | Owner |
|-------|-------|-------|
| 0–6 | Data gen, Kafka setup, Feast init, API skeleton | All |
| 6–14 | Pricing engine, fairness layer | Backend #1, #2, Lead |
| 14–22 | GRU4Rec, recommendations, dashboard | Data/ML, Frontend |
| 22–30 | Integration, WebSocket, stress test | All |
| 30–35 | Polish, docs, demo script | All |
| 35–36 | Live demo & presentation | Lead |

## Tech Stack

- **Event Streaming**: Apache Kafka (3 partitions, 1 broker)
- **Backend**: FastAPI (Python)
- **Feature Store**: Feast (Redis online store, PostgreSQL registry)
- **ML**: PyTorch (GRU4Rec)
- **Frontend**: React 18 + Next.js 14
- **Orchestration**: Docker Compose
- **Database**: PostgreSQL, Redis

## Development Tips

### 1. Running Individual Services
```bash
# Backend only
cd backend && python main.py

# Frontend only
cd frontend && npm run dev

# Data generation only
cd data && python synthetic_data_generator.py
```

### 2. Viewing Logs
```bash
docker-compose logs -f backend
docker-compose logs -f kafka
```

### 3. Testing Latency
```bash
python scripts/benchmark_latency.py
```

### 4. Stress Testing (10M events)
```bash
python scripts/stress_test.py
```

## Sync Checkpoints (Every 4 Hours)

- **Hour 0**: Kickoff, architecture review
- **Hour 4**: Data ready, Kafka flowing
- **Hour 8**: APIs functional, pricing logic working
- **Hour 12**: GRU4Rec training complete
- **Hour 16**: Dashboard prototype live
- **Hour 20**: Full integration complete
- **Hour 24**: All features working, stress testing
- **Hour 28**: Demo script prepared
- **Hour 32**: Final polish
- **Hour 35**: Demo execution

## Troubleshooting

### Kafka Connection Failed
```bash
docker-compose up kafka zookeeper
# Wait 30 seconds for startup
```

### Redis Connection Error
```bash
docker-compose up redis
docker-compose exec redis redis-cli ping
```

### Port Already in Use
```bash
lsof -i :8000  # Check what's using port 8000
kill -9 <PID>
```

## Contact & Support
- Tech Lead: [Your Name]
- Backend #1: [Name]
- Backend #2: [Name]
- Data/ML: [Name]
- Frontend: [Name]

---

**Good luck! 🚀**

