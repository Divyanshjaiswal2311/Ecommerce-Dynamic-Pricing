# Team Roles & Responsibilities

## 5-Person Team Allocation

### 👨‍💻 Backend Engineer #1: Kafka & Feature Store

**Primary Responsibilities**:
1. Deploy and manage Apache Kafka (single-broker setup)
2. Build Kafka consumer to ingest clickstream events
3. Compute real-time features from events
4. Integrate with Feast feature store
5. Optimize feature retrieval latency to <100ms

**Key Files to Own**:
- `backend/utils/kafka_consumer.py`
- `backend/utils/feast_client.py`
- `backend/services/feature_service.py`
- `backend/api/v1/features.py`
- `feast/feature_repo/features.py`
- `kafka/scripts/create_topics.sh`
- `kafka/scripts/produce_events.py`

**Success Metrics**:
- ✅ Kafka consuming 100K+ events/sec without lag
- ✅ Feature API responding in <100ms
- ✅ Zero connection errors between services
- ✅ Features correctly computed and cached

**Timeline**:
- Hours 0–2: Kafka setup + consumer skeleton
- Hours 2–4: Feature computation logic
- Hours 4–6: Feast integration
- Hours 6–8: Latency optimization & benchmarking
- Hours 8+: Support Backend #2 & Lead for integration

**Sync Checkpoints**: Hours 4, 8, 12, 16, 20, 24, 28, 32

---

### 👨‍💻 Backend Engineer #2: Pricing & Recommendations

**Primary Responsibilities**:
1. Implement multi-factor dynamic pricing algorithm
2. Build pricing service API endpoint
3. Integrate GRU4Rec model for recommendations
4. Build recommendation service API endpoint
5. Implement A/B testing framework
6. Ensure pricing decision latency <150ms

**Key Files to Own**:
- `backend/services/pricing_service.py`
- `backend/services/recommendation_service.py`
- `backend/api/v1/pricing.py`
- `backend/api/v1/recommendations.py`
- `backend/api/v1/abtest.py`
- `backend/models/pricing.py`
- `backend/models/recommendation.py`

**Pricing Formula** (implement this exactly):
```python
final_price = base_price × (1 + demand_lift) × (1 - inventory_discount) × segment_multiplier

Where:
- demand_lift = (views_last_5min / avg_views) × 0.15  [0% to 15% max]
- inventory_discount = 0.20 if stock < 10% else 0  [0% to 20%]
- segment_multiplier = 1.0 to 1.1 based on elasticity [per segment]
- Enforce: min_margin=20%, max_discount=30%
```

**Success Metrics**:
- ✅ Pricing endpoint responding in <150ms
- ✅ Recommendation endpoint responding in <100ms
- ✅ Pricing logic follows multi-factor algorithm
- ✅ A/B test metrics comparing correctly
- ✅ Edge cases handled (stockouts, demand spikes)

**Timeline**:
- Hours 4–8: Pricing algorithm & testing
- Hours 8–12: Add recommendation inference layer
- Hours 12–14: A/B test framework
- Hours 14+: Integration with Lead's fairness layer

**Sync Checkpoints**: Hours 4, 8, 12, 16, 20, 24, 28, 32

---

### 📊 Data/ML Engineer: Synthetic Data & GRU4Rec

**Primary Responsibilities**:
1. Generate 10M synthetic clickstream events
2. Define user segments with elasticity profiles
3. Create product catalog (5000+ SKUs, 50 categories)
4. Build feature engineering pipeline
5. Train PyTorch GRU4Rec model
6. Validate recommendation accuracy >25% CTR

**Key Files to Own**:
- `data/synthetic_data_generator.py`
- `data/data_schemas.py`
- `data/preprocessing/event_processor.py`
- `data/preprocessing/feature_extractor.py`
- `data/models/gru4rec_model.py`
- `data/models/train.py`
- `data/models/inference.py`

**Synthetic Data Specs**:
- 10M clickstream events (user_id, product_id, event_type, timestamp, device)
- 5000 products across 50 categories
- 3 user segments: high_spenders (10% elasticity), bargain_hunters (50% elasticity), price_insensitive (5% elasticity)
- Seasonal patterns: +20% demand spike at 8 PM, lower on weekends
- 50 competitor products with simulated price changes

**GRU4Rec Model**:
- Input: sequence of 5 recently viewed products + context (category_affinity, time_of_day, device)
- Output: top-5 recommended products + purchase probability
- Training: 5 epochs on synthetic sessions
- Validation: measure recommendation CTR on holdout set (target: >25%)
- Cold-start: fallback to category-based popularity + time-of-day heuristics

**Success Metrics**:
- ✅ 10M events generated and validated
- ✅ GRU4Rec model trained and checkpoint saved
- ✅ Recommendation accuracy >25% CTR on test set
- ✅ Cold-start strategy working for new users
- ✅ Model inference <100ms on CPU

**Timeline**:
- Hours 0–2: Data generation (Faker + NumPy)
- Hours 2–4: Data validation & loading to Kafka
- Hours 4–10: GRU4Rec model training
- Hours 10–12: Model validation & optimization
- Hours 12+: Support Backend #2 with inference layer

**Sync Checkpoints**: Hours 4, 8, 12, 16, 20, 24, 28, 32

---

### 🎨 Frontend Engineer: React/Next.js Dashboard

**Primary Responsibilities**:
1. Build React/Next.js dashboard application
2. Create PricingHeatmap component (real-time price visualization)
3. Create FairnessScorecard component (bias detection metrics)
4. Create ABTestComparison component (strategy toggle)
5. Create EventStream component (live Kafka events)
6. Implement WebSocket for real-time updates
7. Ensure responsive design & smooth animations

**Key Files to Own**:
- `frontend/src/pages/dashboard.tsx`
- `frontend/src/components/PricingHeatmap.tsx`
- `frontend/src/components/FairnessScorecard.tsx`
- `frontend/src/components/ABTestComparison.tsx`
- `frontend/src/components/EventStream.tsx`
- `frontend/src/components/RevenueImpact.tsx`
- `frontend/src/services/api.ts`
- `frontend/src/services/websocket.ts`
- `frontend/src/hooks/useLiveUpdates.ts`

**Dashboard Components**:

1. **PricingHeatmap**:
   - Grid of 500 products (10 columns × 50 rows)
   - Color-coded: red (price ↑), green (price ↓), blue (static)
   - Show base_price → final_price transition
   - Real-time updates every 5 sec

2. **FairnessScorecard**:
   - Pricing variance by segment (high/medium/low)
   - Bias flags (highlight >5% variance)
   - Fairness score: % of prices passing audit
   - Target: 99%+ fairness

3. **ABTestComparison**:
   - Toggle between Strategy A (aggressive pricing) & B (conservative)
   - Side-by-side metrics: conversion rate, AOV, margin
   - Estimated revenue uplift display (5–10%)

4. **EventStream**:
   - Live Kafka events flowing (user click → view → price → recommendation)
   - Show 10 most recent events

5. **RevenueImpact**:
   - Display estimated ROI vs. static pricing
   - Show confidence intervals (10th, 50th, 90th percentiles)

**Success Metrics**:
- ✅ Dashboard loading in <2 sec
- ✅ Components updating in real-time
- ✅ No console errors
- ✅ Responsive on mobile & desktop
- ✅ Smooth animations (no lag)

**Timeline**:
- Hours 4–8: Scaffold Next.js, pages, components
- Hours 8–12: Build components (heatmap, fairness, A/B)
- Hours 12–16: API integration & data fetching
- Hours 16–20: WebSocket connection & live updates
- Hours 20–24: UI polish & animations
- Hours 24+: Final responsive design pass

**Sync Checkpoints**: Hours 4, 8, 12, 16, 20, 24, 28, 32

---

### 🚀 You (Tech Lead): Architecture, Integration & Fairness

**Primary Responsibilities**:
1. Design system architecture & data flow
2. Orchestrate integration between all services
3. Build fairness audit layer
4. Implement end-to-end testing & benchmarking
5. Prepare demo script & presentation
6. Lead 4-hour sync meetings
7. Manage contingencies & timeline

**Key Files to Own**:
- `backend/services/fairness_service.py`
- `backend/api/v1/fairness.py`
- `docs/ARCHITECTURE.md`
- `docs/API_DOCS.md`
- `docs/SETUP_GUIDE.md`
- `docs/SYNC_SCHEDULE.md`
- `scripts/benchmark_latency.py`
- `scripts/stress_test.py`
- `docker-compose.yml` (validation)

**Fairness Audit Logic** (implement this):
```python
Fairness Audit runs every 5 minutes:
1. For each user segment (high/medium/low):
   - Get last 100 pricing decisions
   - Calculate mean price & std deviation
2. For same product & demand state:
   - Check if segment variance > 5%
   - Flag as bias if variance excessive
3. Generate report:
   - fairness_score = (non-flagged_prices / total_prices) × 100
   - Target: >99% fair pricing
```

**E2E Integration Flow**:
```
Synthetic Events → Kafka → Backend #1 (consumer) → Feast (Redis)
                                    ↓
                Backend #2 (pricing + recommendations)
                                    ↓
                Fairness Audit (You) → Log decision
                                    ↓
                React Dashboard (Frontend) ← WebSocket
```

**Success Metrics**:
- ✅ All 4 services working together (<300ms e2e latency)
- ✅ Fairness audit running automatically
- ✅ E2E test covering full flow (100K events)
- ✅ Demo runs without crashes (3+ iterations)
- ✅ Latency benchmarks documented

**Timeline**:
- Hours 0–1: Architecture kickoff & team alignment
- Hours 1–6: Support all teams (unblocking issues)
- Hours 6–12: Build fairness layer
- Hours 12–20: E2E integration & testing
- Hours 20–28: Benchmarking & stress testing
- Hours 28–35: Demo script & presentation prep
- Hours 35–36: Lead demo execution

**Sync Checkpoints**: Hours 0, 4, 8, 12, 16, 20, 24, 28, 32, 35

---

## Communication Protocol

### Daily Syncs (Every 4 Hours)
- **Duration**: 20–30 minutes
- **Time**: Hours 0, 4, 8, 12, 16, 20, 24, 28, 32, 35
- **Format**: Each person reports: (1) Completed, (2) In Progress, (3) Blockers
- **Action**: Tech Lead unblocks issues, reassigns if behind

### Async Communication
- **Slack channel**: `#ecommerce-hackathon`
- **File sharing**: GitHub + shared folder
- **Issues**: Create GitHub issues for blockers

### Code Review
- **Frequency**: After each major component
- **Lead reviews**: Pricing logic, fairness audit, integration
- **Peer reviews**: Components, APIs

---

## If Someone Gets Stuck

**Backend #1** (Kafka/Feast stuck):
- Fallback: Use mock Kafka events (CSV → memory)
- Support: Backend #2 or Lead can help debug Docker

**Backend #2** (Pricing/Recommendations stuck):
- Fallback: Use simplified pricing formula (linear)
- Support: Data/ML engineer helps with model inference

**Data/ML** (GRU4Rec training too slow):
- Fallback: Use heuristic recommendations (category popularity)
- Support: Can't fail here; always have fallback ready

**Frontend** (Dashboard components not connecting):
- Fallback: Show Postman requests instead of UI
- Support: Backend engineer helps with API debugging

**Tech Lead** (Integration issues):
- Escalate: Ask team members to debug their service
- Fallback: Run services independently, demo each

---

## Accountability Matrix

| Task | Owner | Reviewer | Deadline |
|------|-------|----------|----------|
| Kafka setup | Backend #1 | Lead | Hour 2 |
| Feature API | Backend #1 | Lead | Hour 6 |
| Pricing engine | Backend #2 | Lead | Hour 12 |
| GRU4Rec model | Data/ML | Lead | Hour 12 |
| Dashboard | Frontend | Lead | Hour 20 |
| Fairness audit | Lead | Backend #2 | Hour 16 |
| E2E integration | Lead | All | Hour 20 |
| Demo script | Lead | Frontend | Hour 28 |
| Presentation | Lead | All | Hour 35 |

---

**You've got this! 💪 Focus on your role, support teammates, and deliver incremental value every 4 hours.**

