# 🎯 IMPLEMENTATION GUIDE – START HERE

**Status**: ✅ Starter Code Ready  
**Team**: 5 people | **Duration**: 36 hours | **Go Time**: NOW!

---

## 📌 BEFORE YOU START (5 Minutes)

### 1. Clone/Update Your Repository
```bash
cd ecommerce-pricing-engine
git pull  # Get latest starter code
```

### 2. Create `.env` File
```bash
cp .env.example .env
# No changes needed for local development
```

### 3. Install Dependencies
```bash
# Backend
pip install -r backend/requirements.txt

# Data/ML
pip install -r data/requirements.txt

# Feast
pip install -r feast/requirements.txt

# Frontend
cd frontend && npm install && cd ..
```

### 4. Start Docker Services
```bash
docker-compose up -d
docker-compose ps  # Verify all running
```

### 5. Verify Setup
```bash
# Check backend
python -c "from backend.app.config import settings; print('✅ Backend OK')"

# Check data module
python -c "from data.data_schemas import ClickstreamEvent; print('✅ Data OK')"

# Check frontend
cd frontend && npm list react > /dev/null && echo "✅ Frontend OK" && cd ..
```

---

## 👨‍💻 TEAM-SPECIFIC NEXT STEPS

### Backend Engineer #1 (Kafka & Feast)

**What You Have**:
- ✅ FastAPI skeleton (`backend/app/main.py`)
- ✅ Configuration system (`backend/app/config.py`)
- ✅ Folder structure ready

**What You Need to Build** (Hours 0–8):

1. **Kafka Consumer** (`backend/app/utils/kafka_consumer.py`)
   ```python
   # TODO: Implement this
   from kafka import KafkaConsumer
   import json
   
   class ClickstreamConsumer:
       def __init__(self, broker):
           self.consumer = KafkaConsumer(
               'clickstream-events',
               bootstrap_servers=broker,
               auto_offset_reset='earliest',
               value_deserializer=lambda m: json.loads(m.decode('utf-8'))
           )
       
       def consume_events(self):
           # Consume and process events
           # Compute features
           # Store in Feast
           pass
   ```

2. **Feast Client** (`backend/app/utils/feast_client.py`)
   ```python
   # TODO: Implement this
   from feast import FeatureStore
   
   class FeastClient:
       def __init__(self, repo_path):
           self.fs = FeatureStore(repo_path)
       
       def get_features(self, user_id):
           # Retrieve features for user from Redis
           pass
       
       def store_features(self, user_id, features):
           # Store computed features
           pass
   ```

3. **Feature Service** (`backend/app/services/feature_service.py`)
   ```python
   # TODO: Implement this
   # Service to compute real-time features
   # - session_engagement_score
   # - category_affinity
   # - purchase_intent
   # - price_sensitivity
   ```

4. **Feature API Endpoint** (`backend/app/api/v1/features.py`)
   ```python
   # TODO: Implement this
   # GET /api/v1/features/{user_id}
   # Returns: user features from Feast
   ```

**Success Metric**: Feature API responds in <100ms

**Timeline**: Hours 0–2 (setup), 2–6 (implementation), 6–8 (optimization)

---

### Backend Engineer #2 (Pricing & Recommendations)

**What You Have**:
- ✅ FastAPI skeleton
- ✅ Configuration system
- ✅ Folder structure ready

**What You Need to Build** (Hours 4–16):

1. **Pricing Service** (`backend/app/services/pricing_service.py`)
   ```python
   # TODO: Implement this
   class PricingEngine:
       def calculate_price(self, product_id, user_id, inventory, competitor_prices):
           # 1. Fetch user features from Feast
           # 2. Calculate demand velocity
           # 3. Apply inventory discount
           # 4. Enforce competitor parity
           # 5. Apply segment multiplier
           # 6. Enforce business rules
           # 7. Return: final_price + reasoning
           pass
   ```

2. **Pricing API** (`backend/app/api/v1/pricing.py`)
   ```python
   # TODO: Implement this
   # POST /api/v1/price-product
   # Input: {product_id, user_id, inventory, competitor_prices}
   # Output: {final_price, reasoning}
   ```

3. **Recommendation Service** (`backend/app/services/recommendation_service.py`)
   ```python
   # TODO: Implement this
   class RecommendationEngine:
       def __init__(self, model_path):
           # Load GRU4Rec model
           pass
       
       def get_recommendations(self, user_id, session_products):
           # 1. Get user's recent products
           # 2. Pass through GRU4Rec model
           # 3. Get top-5 recommendations
           # 4. Filter out purchased/OOS items
           # 5. Return with probabilities
           pass
   ```

4. **Recommendations API** (`backend/app/api/v1/recommendations.py`)
   ```python
   # TODO: Implement this
   # GET /api/v1/recommend/{user_id}?limit=5
   # Output: {recommendations: [{product_id, probability, name, price}]}
   ```

**Success Metric**: Pricing <150ms, Recommendations <100ms

**Timeline**: Hours 4–8 (pricing), 8–14 (recommendations), 14–16 (integration)

---

### Data/ML Engineer

**What You Have**:
- ✅ Data schemas (`data/data_schemas.py`)
- ✅ Synthetic data generator skeleton (`data/synthetic_data_generator.py`)

**What You Need to Build** (Hours 0–14):

1. **Complete Synthetic Data Generator** (`data/synthetic_data_generator.py`)
   ```python
   # TODO: Finish implementation
   # Generate 10M clickstream events
   # Include:
   # - User segments (high_spenders, bargain_hunters, price_insensitive)
   # - Product categories (10 types)
   # - Event types (view, search, cart_add, purchase)
   # - Timestamps (last 7 days)
   # Output: Parquet files
   ```

2. **Feature Engineering** (`data/preprocessing/feature_extractor.py`)
   ```python
   # TODO: Implement this
   # Compute features from events:
   # - session_engagement_score
   # - category_affinity
   # - purchase_intent
   # - price_sensitivity
   ```

3. **GRU4Rec Model** (`data/models/gru4rec_model.py`)
   ```python
   # TODO: Implement this
   import torch
   from torch import nn
   
   class GRU4Rec(nn.Module):
       def __init__(self, input_size, hidden_size, output_size):
           super().__init__()
           self.gru1 = nn.GRU(input_size, hidden_size, batch_first=True)
           self.gru2 = nn.GRU(hidden_size, hidden_size, batch_first=True)
           self.dense = nn.Linear(hidden_size, output_size)
       
       def forward(self, x):
           # Forward pass through GRU layers
           pass
   ```

4. **Training Script** (`data/models/train.py`)
   ```python
   # TODO: Implement this
   # Train GRU4Rec on synthetic sessions
   # 5 epochs minimum
   # Validate on holdout set
   # Target: >25% CTR
   ```

5. **Inference Script** (`data/models/inference.py`)
   ```python
   # TODO: Implement this
   # Load trained model
   # Provide inference function
   # Return top-5 recommendations
   ```

**Success Metric**: 10M events generated, model accuracy >25% CTR

**Timeline**: Hours 0–3 (data gen), 3–10 (model training), 10–14 (optimization)

---

### Frontend Engineer

**What You Have**:
- ✅ Next.js skeleton (`frontend/next.config.js`, `src/app/page.tsx`)
- ✅ TypeScript config ready

**What You Need to Build** (Hours 12–28):

1. **API Client** (`frontend/src/services/api.ts`)
   ```typescript
   // TODO: Implement this
   import axios from 'axios'
   
   const api = axios.create({
     baseURL: process.env.NEXT_PUBLIC_API_URL || 'http://localhost:8000'
   })
   
   export const fetchFeatures = (userId: string) => 
     api.get(`/api/v1/features/${userId}`)
   
   export const fetchPricing = (productId: string, userId: string) =>
     api.post('/api/v1/price-product', { productId, userId })
   
   export const fetchRecommendations = (userId: string) =>
     api.get(`/api/v1/recommend/${userId}`)
   
   export const fetchFairnessMetrics = () =>
     api.get('/api/v1/fairness/audit')
   ```

2. **Components** (Create in `frontend/src/components/`)
   - `PricingHeatmap.tsx` – Grid of products with live prices
   - `FairnessScorecard.tsx` – Fairness metrics display
   - `ABTestComparison.tsx` – A/B test toggle + metrics
   - `EventStream.tsx` – Live event feed
   - `RevenueImpact.tsx` – ROI display

3. **Dashboard Page** (`frontend/src/app/page.tsx`)
   ```typescript
   // TODO: Implement this
   // Import all components
   // Fetch data from APIs
   // Display dashboard
   // Real-time updates
   ```

4. **Custom Hooks** (`frontend/src/hooks/`)
   - `useFetchFeatures.ts` – Fetch user features
   - `useLiveUpdates.ts` – WebSocket connection
   - `usePricing.ts` – Pricing data fetching

**Success Metric**: Dashboard loads in <2 sec, components display live data

**Timeline**: Hours 12–16 (setup), 16–22 (components), 22–28 (integration)

---

### You (Tech Lead)

**What You Need to Build** (Hours 1–36):

1. **Fairness Service** (`backend/app/services/fairness_service.py`)
   ```python
   # TODO: Implement this
   class FairnessAudit:
       def run_audit(self):
           # 1. Get last 1000 pricing decisions
           # 2. Group by segment & product
           # 3. Calculate variance
           # 4. Detect bias (>5% variance)
           # 5. Generate report
           # 6. Update fairness_score
           pass
   ```

2. **Fairness API** (`backend/app/api/v1/fairness.py`)
   ```python
   # TODO: Implement this
   # GET /api/v1/fairness/audit
   # Output: fairness metrics & bias flags
   ```

3. **Integration & E2E Testing** (`scripts/`)
   - Test full data flow: event → feature → pricing → fairness → dashboard
   - Measure latency at each step
   - Stress test with 10M events

4. **Demo Script** (later, hours 28–35)
   - Hour-by-hour walkthrough
   - Live data flow
   - Fairness showcase

---

## 🚀 HOUR-BY-HOUR EXECUTION

### Hour 0: Kickoff
```bash
# Sync: 30 min
# - Review architecture
# - Confirm roles
# - Q&A

# Setup: 30 min
# - Docker running
# - Dependencies installed
# - Code cloned & tested
```

### Hours 1–4: Data & Infrastructure
```bash
# Data/ML: Generate 10M events (2 hours)
python data/synthetic_data_generator.py

# Backend #1: Kafka setup (1 hour)
docker-compose logs kafka  # Verify running
bash kafka/scripts/create_topics.sh

# Backend #1: Feast init (1 hour)
cd feast/feature_repo && feast apply
```

### Hours 4–8: Features & APIs
```bash
# Backend #1: Implement feature consumer & API
# - Kafka consumer
# - Feature computation
# - Feast integration
# - Test: curl http://localhost:8000/api/v1/features/user_123

# Backend #2: Start pricing logic skeleton
# - Implement pricing formula
# - Add API endpoint
# - Hardcoded responses OK for now
```

### Hours 8–14: Pricing Engine & Model
```bash
# Backend #2: Complete pricing engine
# - Multi-factor algorithm
# - Business rules enforcement
# - Test latency <150ms

# Data/ML: Train GRU4Rec
# - Model training (5 epochs)
# - Validate accuracy >25%
# - Save checkpoint
```

### Hours 14–20: Dashboard & Integration
```bash
# Frontend: Build dashboard components
# - API client setup
# - Component skeletons
# - Data fetching

# Lead: Integration testing
# - Connect all services
# - E2E flow working
# - Measure latency
```

### Hours 20–28: Full System
```bash
# All: Stress testing (100K events)
# - No crashes
# - Measure throughput
# - Profile latency

# Frontend: Real-time updates
# - WebSocket integration
# - Live data refresh
```

### Hours 28–35: Polish & Demo Prep
```bash
# All: Code cleanup & documentation
# - Remove TODOs
# - Add comments
# - Fix bugs

# Lead: Demo script preparation
# - Write presentation
# - Practice 3x
# - Create slides
```

### Hours 35–36: Live Demo
```bash
# Execute demo (3–5 min)
# Answer Q&A
# WIN 🏆
```

---

## 🔧 QUICK COMMANDS

```bash
# Start everything
docker-compose up -d

# Check services
docker-compose ps

# View logs
docker-compose logs -f backend
docker-compose logs -f kafka
docker-compose logs -f redis

# Test backend
curl http://localhost:8000/docs         # Swagger UI
curl http://localhost:8000/health        # Health check

# Test frontend
cd frontend && npm run dev                # Start dev server
# Open http://localhost:3000

# Run tests
pytest backend/tests/

# Generate data
python data/synthetic_data_generator.py

# Train model
python data/models/train.py

# Benchmark latency
python scripts/benchmark_latency.py
```

---

## 📊 SUCCESS CHECKLIST (Hour 4)

- [ ] Docker services running (Kafka, Redis, Postgres)
- [ ] Backend app boots without errors: `python backend/main.py`
- [ ] Data generator runs: `python data/synthetic_data_generator.py`
- [ ] Frontend setup works: `cd frontend && npm install`
- [ ] 10M events generated (or at least 1M for testing)
- [ ] Team synced & everyone understands their role

---

## ⚠️ COMMON ISSUES & FIXES

| Issue | Fix |
|-------|-----|
| `Kafka connection refused` | Check: `docker-compose logs kafka` |
| `Redis connection error` | Check: `docker-compose exec redis redis-cli ping` |
| `ModuleNotFoundError` | Run: `pip install -r backend/requirements.txt` |
| `Port already in use` | Check: `lsof -i :8000` and kill process |
| `npm ERR!` | Delete `node_modules` & `package-lock.json`, reinstall |

---

## 🎯 MINIMUM VIABLE PRODUCT (MVP)

By Hour 20, you MUST have:
- ✅ 10M synthetic events generated
- ✅ Kafka flowing events
- ✅ Features computed & stored in Feast
- ✅ Pricing engine calculating prices
- ✅ Recommendations working (even if heuristic)
- ✅ Fairness audit running
- ✅ Dashboard displaying data (even if minimal)

**Anything after hour 20 is polish.** Don't skip MVP for nice-to-haves!

---

## 🏆 REMEMBER

> **Speed > Perfection**
> 
> Get working MVP in 20 hours. Polish in final 15 hours. Many features fail because teams spend too much time perfecting early features instead of shipping MVP first.
>
> **Measure > Assume**
>
> Dashboard must show: latency, fairness, revenue uplift. Numbers win games, not features.
>
> **Communicate > Assume**
>
> Sync every 4 hours. If someone is stuck, tell the team immediately. Don't suffer in silence.

---

## 📞 NEED HELP?

1. **Check docs**: `DOCUMENTATION_INDEX.md`
2. **Check architecture**: `docs/ARCHITECTURE.md`
3. **Check your role**: `docs/TEAM_ROLES.md`
4. **Post in Slack**: #ecommerce-hackathon
5. **Lead responds**: Within 15 min

---

## 🎬 LET'S GO!

You have:
- ✅ Complete documentation (200+ pages)
- ✅ Starter code (ready for implementation)
- ✅ 36-hour roadmap (hour-by-hour guide)
- ✅ 5-person team (clear roles)
- ✅ Success criteria (measurable)

**Now execute with confidence. You've got this! 💪🚀**

---

**Status**: 🟢 READY TO BUILD  
**Start Time**: NOW!  
**End Time**: 36 hours from now  
**Goal**: WIN 🏆

Let's go! 🚀

