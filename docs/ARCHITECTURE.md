# System Architecture & Design

## High-Level Architecture

```
┌─────────────────────────────────────────────────────────────────────┐
│                     SYNTHETIC DATA LAYER                            │
│  10M clickstream events (user activity, product views, purchases)   │
└────────────────────────────┬────────────────────────────────────────┘
                             ↓
┌─────────────────────────────────────────────────────────────────────┐
│                    KAFKA EVENT STREAMING                            │
│  Topic: clickstream-events | Partitions: 3 | Brokers: 1            │
│  Throughput: 100K+ events/sec | Retention: 24 hours                │
└────────────────────────────┬────────────────────────────────────────┘
                             ↓
┌─────────────────────────────────────────────────────────────────────┐
│              BACKEND #1: FEATURE COMPUTATION                        │
│  Kafka Consumer → Real-time feature extraction → Feast API         │
│                                                                      │
│  Computes:                                                          │
│  • session_engagement_score (activity in current session)          │
│  • category_affinity (weighted product preferences)                │
│  • purchase_intent (likelihood of conversion)                      │
│  • price_sensitivity (elasticity: high/medium/low)                 │
│  • time_of_day_preference (category pref by hour)                  │
│  • recent_purchase_value (avg AOV last 5 purchases)               │
│                                                                      │
│  Latency Target: Event→Features <100ms                            │
└────────────────────┬──────────────────────────────────────────────┘
                     ↓
        ┌────────────────────────────┐
        │ Feast Feature Store (Redis)│
        │ TTL: 24 hours             │
        │ Online store latency: <50ms│
        └────────────────────────────┘
                     ↓
        ┌─────────────────────────────────────────┐
        │ Feature API (Backend #1)                │
        │ GET /api/v1/features/{user_id}         │
        │ Response time: <100ms                  │
        └─────────────────────────────────────────┘
                     ↓
┌─────────────────────────────────────────────────────────────────────┐
│              BACKEND #2: PRICING ENGINE                             │
│                                                                      │
│  Input: product_id, user_id, inventory, competitor_prices         │
│  1. Fetch user features (via Feast)                                │
│  2. Calculate demand_lift (views/purchases last 5min)              │
│  3. Apply inventory discount (critical stock → -20%)               │
│  4. Enforce competitor parity (+10% max)                           │
│  5. Apply segment elasticity multiplier                            │
│  6. Enforce business rules (min 20% margin, max 30% discount)      │
│  7. Generate pricing reasoning chain                               │
│                                                                      │
│  Formula:                                                           │
│  final_price = base_price × (1 + demand_lift)                     │
│              × (1 - inventory_discount)                            │
│              × segment_multiplier                                  │
│                                                                      │
│  Latency Target: <150ms per pricing decision                       │
└────────────────┬───────────────────────────────────────────────────┘
                 ↓
        ┌───────────────────────────────────┐
        │ Pricing API (Backend #2)          │
        │ POST /api/v1/price-product        │
        │ Response: final_price + reasoning │
        └───────────────────────────────────┘
                 ↓
┌─────────────────────────────────────────────────────────────────────┐
│              YOU (LEAD): FAIRNESS AUDIT LAYER                       │
│                                                                      │
│  Runs every 5 minutes:                                             │
│  1. Analyze last 1000 pricing decisions                            │
│  2. For each segment (high/medium/low):                            │
│     - Calculate mean price & std deviation                         │
│  3. Detect anomalies:                                              │
│     - If variance > 5% for same product & demand state → FLAG      │
│     - Generate bias report                                         │
│  4. Fairness metrics:                                              │
│     - % prices passing audit (target: >99%)                        │
│     - Flagged decisions logged for review                          │
│                                                                      │
│  Output: Fairness scorecard for dashboard                          │
└────────────────┬───────────────────────────────────────────────────┘
                 ↓
        ┌───────────────────────────────────┐
        │ Fairness API (Lead)               │
        │ GET /api/v1/fairness/audit        │
        │ Response: fairness_score, flags   │
        └───────────────────────────────────┘
                 ↓
┌─────────────────────────────────────────────────────────────────────┐
│              BACKEND #2: RECOMMENDATION ENGINE                      │
│                                                                      │
│  Model: GRU4Rec (PyTorch)                                          │
│  Input: sequence of 5 recently viewed products + context           │
│  Output: top-5 recommended products + purchase probability         │
│                                                                      │
│  If model not trained (cold-start fallback):                       │
│  • Use category-based popularity                                   │
│  • Time-of-day heuristic (e.g., electronics popular at 9 PM)      │
│  • Co-purchase rules (frequently bought together)                  │
│                                                                      │
│  Latency Target: <100ms per recommendation                         │
└────────────────┬───────────────────────────────────────────────────┘
                 ↓
        ┌────────────────────────────────────┐
        │ Recommendation API (Backend #2)    │
        │ GET /api/v1/recommend/{user_id}    │
        │ Response: top-5 products + probs   │
        └────────────────────────────────────┘
                 ↓
┌─────────────────────────────────────────────────────────────────────┐
│              A/B TESTING FRAMEWORK (Backend #2)                     │
│                                                                      │
│  Strategy A (Aggressive):                                          │
│  • Increase price by 15% when demand high                          │
│  • Reduce discount floor to 20%                                    │
│  • Target: high margin, higher conversion risk                     │
│                                                                      │
│  Strategy B (Conservative):                                        │
│  • Increase price by 5% when demand high                           │
│  • Reduce discount floor to 30%                                    │
│  • Target: high conversion, lower margin                           │
│                                                                      │
│  Metrics per strategy:                                             │
│  • Conversion rate                                                 │
│  • Average Order Value (AOV)                                       │
│  • Profit margin                                                   │
│  • Estimated revenue uplift                                        │
└────────────────┬───────────────────────────────────────────────────┘
                 ↓
        ┌─────────────────────────────────────────┐
        │ A/B Test API (Backend #2)               │
        │ POST /api/v1/abtest/select-strategy     │
        │ Response: metrics comparison            │
        └─────────────────────────────────────────┘
                 ↓
┌─────────────────────────────────────────────────────────────────────┐
│              REACT/NEXT.JS FRONTEND DASHBOARD                       │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │ 1. PRICING HEATMAP                                          │  │
│  │    500 products in grid (10x50)                             │  │
│  │    • Color: red (↑), green (↓), blue (static)               │  │
│  │    • Show: base_price → final_price transition             │  │
│  │    • Update frequency: every 5 sec                         │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │ 2. FAIRNESS SCORECARD                                       │  │
│  │    • Pricing variance by segment (high/medium/low)         │  │
│  │    • Fairness score: % passing audit (target: >99%)        │  │
│  │    • Bias flags (red = anomaly detected)                   │  │
│  │    • Refreshes every 5 min (audit frequency)               │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │ 3. A/B TEST COMPARISON                                      │  │
│  │    • Toggle: Strategy A vs Strategy B                      │  │
│  │    • Metrics: conversion rate, AOV, margin                 │  │
│  │    • Revenue uplift: 5-10% est. increase                   │  │
│  │    • Confidence intervals (10th, 50th, 90th percentiles)   │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │ 4. EVENT STREAM (LIVE)                                      │  │
│  │    • Real-time Kafka events flowing in                     │  │
│  │    • Show: user click → product view → price update        │  │
│  │    • Latest 10 events displayed                            │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  ┌─────────────────────────────────────────────────────────────┐  │
│  │ 5. REVENUE IMPACT                                           │  │
│  │    • Est. ROI vs static pricing (5-10% uplift)             │  │
│  │    • Confidence bands (pessimistic to optimistic)          │  │
│  └─────────────────────────────────────────────────────────────┘  │
│                                                                      │
│  Communication:                                                    │
│  • REST API polling every 2 sec                                    │
│  • WebSocket for real-time event stream                            │
│  • Loading state & error handling                                  │
└─────────────────────────────────────────────────────────────────────┘
```

---

## Data Flow (Detailed)

### 1. Event Ingestion → Feature Computation
```
Step 1: Kafka Producer (Data/ML)
├─ Generate/ingest clickstream events (10M)
└─ Send to Kafka topic: clickstream-events

Step 2: Backend #1 (Kafka Consumer)
├─ Poll events from topic (batch size: 1000)
├─ Deserialize event JSON
├─ Extract key fields: user_id, product_id, event_type, timestamp
└─ Queue for feature computation

Step 3: Feature Extraction (Backend #1)
├─ Aggregate events by user_id + session_id
├─ Compute engagement_score = (num_events / session_duration)
├─ Compute category_affinity = weighted average of viewed categories
├─ Estimate purchase_intent from event sequence (cart additions > views)
├─ Segment user: high/medium/low elasticity
└─ Store features in Feast (Redis online store)

Timing: Event ingestion (100ms) + Feature compute (50ms) + Feast store (50ms) = ~200ms total
Target: <100ms for feature retrieval (most of latency is computation)
```

### 2. Pricing Decision
```
Step 1: Backend #2 receives pricing request
├─ Input: product_id, user_id, current_inventory, competitor_prices
└─ API endpoint: POST /api/v1/price-product

Step 2: Fetch features & context
├─ Call Feast API: GET /features/{user_id} → get user features
├─ Lookup product base_price from catalog
├─ Get current inventory level
├─ Get competitor prices (pre-computed/simulated)
└─ Timing: ~50ms

Step 3: Calculate demand velocity
├─ Count events (user_id=X, product_id=Y) in last 5 minutes
├─ Compare to 7-day rolling average
├─ demand_lift = (recent_views / avg_views) × 0.15  [capped at 15%]
└─ Timing: ~20ms (cache lookup)

Step 4: Apply discounts & multipliers
├─ IF inventory < 10% capacity:
│   └─ inventory_discount = 0.20 (apply 20% discount)
├─ IF price > competitor_price + 10%:
│   └─ max_price = competitor_price × 1.10  (enforce parity)
├─ IF segment == high_elasticity:
│   └─ segment_multiplier = 0.95 (more price sensitive)
└─ Timing: ~10ms

Step 5: Apply business rules
├─ final_price = base_price × (1 + demand_lift) × (1 - inventory_discount) × segment_multiplier
├─ IF final_price < base_price × 1.20:
│   └─ final_price = base_price × 1.20  (enforce min 20% margin)
├─ IF (base_price - final_price) > base_price × 0.30:
│   └─ discount_pct = 30%  (cap max discount to 30%)
└─ Timing: ~10ms

Step 6: Generate reasoning chain
├─ Log: {demand_lift: 0.15, inventory_discount: 0.20, segment_multiplier: 0.95}
├─ Store to audit log (Postgres or file)
└─ Timing: ~10ms

Step 7: Return response
└─ JSON: {final_price: 47.50, base_price: 50.00, reasoning: {...}}

Total latency: 50 + 20 + 10 + 10 + 10 = 100ms target (Backend #2: <150ms allowed)
```

### 3. Fairness Audit (Every 5 minutes)
```
Step 1: Collect pricing decisions from audit log
├─ Query last 1000 pricing decisions
├─ Filter by: timestamp in [now-5min, now]
└─ Group by: user_segment

Step 2: Segment analysis (for each: high, medium, low)
├─ Calculate mean price: μ = Σ(prices) / n
├─ Calculate std deviation: σ = √(Σ(price - μ)² / n)
├─ Find outliers: |price - μ| > 2σ
└─ Count flagged prices

Step 3: Product-level fairness check
├─ For each product:
│   ├─ Get all pricing decisions in last 5 min
│   ├─ Group by segment
│   ├─ Check if variance > 5% (after controlling for demand/inventory)
│   └─ IF variance excessive: FLAG as bias
└─ Timing: ~500ms (O(n) scan)

Step 4: Generate fairness report
├─ fairness_score = (non_flagged / total) × 100
├─ Target: >99% fair pricing
├─ Flagged decisions: [list of bias instances]
└─ Export to dashboard

Step 5: Action if bias detected
├─ Log warning
├─ Notify lead engineer (via API flag)
├─ Adjust future pricing to be more conservative
└─ OR investigate root cause (genuine demand difference vs. discrimination)

Timing: ~500ms per audit run
```

### 4. Recommendations
```
Step 1: Backend #2 receives recommendation request
├─ Input: user_id (and optional: session_id, context)
└─ API endpoint: GET /api/v1/recommend/{user_id}?limit=5

Step 2: Cold-start check
├─ IF user has <2 products viewed:
│   ├─ Use category popularity heuristic
│   ├─ Filter by time-of-day (e.g., electronics at 9 PM)
│   ├─ Return top-5 products
│   └─ Timing: ~20ms
├─ ELSE:
│   └─ Use GRU4Rec model (see Step 3)

Step 3: GRU4Rec inference (if user has history)
├─ Get user's last 5 viewed products
├─ Embed each product (pre-computed embeddings stored in Redis)
├─ Pass sequence + context (category_affinity, time_of_day) to GRU4Rec
├─ Model outputs: top-5 product IDs + purchase probabilities
└─ Timing: ~50ms (model inference on CPU)

Step 4: Rank & filter recommendations
├─ Remove already purchased products
├─ Remove out-of-stock products
├─ Rank by purchase probability (descending)
├─ Return top-5
└─ Timing: ~10ms

Step 5: Return response
└─ JSON: {recommendations: [{product_id, prob, name, price}, ...]}

Total latency: 50ms (model) + 20ms (filtering) = ~70ms target (<100ms allowed)
```

---

## Database & Storage Schema

### Kafka Topic: clickstream-events
```json
{
  "user_id": "u_12345",
  "session_id": "sess_abc123",
  "product_id": "p_98765",
  "event_type": "view|search|cart_add|purchase",
  "timestamp": 1704067200000,
  "device": "mobile|desktop",
  "category": "electronics",
  "price": 49.99,
  "quantity": 1
}
```

### Feast Features (Redis)
```
Key: "user_123"
Value: {
  "session_engagement_score": 0.75,
  "category_affinity_electronics": 0.60,
  "category_affinity_fashion": 0.20,
  "purchase_intent": 0.45,
  "price_sensitivity": "high",
  "time_of_day_preference": "evening",
  "recent_purchase_value": 120.50,
  "last_updated": 1704067200000
}
```

### Audit Log (Postgres)
```sql
CREATE TABLE pricing_audit (
  id SERIAL PRIMARY KEY,
  user_id VARCHAR(50),
  product_id VARCHAR(50),
  base_price FLOAT,
  final_price FLOAT,
  demand_lift FLOAT,
  inventory_discount FLOAT,
  segment_multiplier FLOAT,
  user_segment VARCHAR(20),
  timestamp BIGINT,
  fairness_flag BOOLEAN
);
```

### GRU4Rec Model
```
Input shape: (batch_size, seq_len=5, embedding_dim=64)
Hidden size: 128
Layers: 2 GRU layers + 1 dense output layer
Output shape: (batch_size, num_products=5000)
Checkpoint saved: data/models/checkpoints/gru4rec_model.pt
```

---

## Performance Targets

| Component | Metric | Target | Comment |
|-----------|--------|--------|---------|
| Kafka | Throughput | >100K events/sec | Single broker sufficient |
| Backend #1 | Feature retrieval | <100ms | Feast + Redis caching |
| Backend #2 | Pricing decision | <150ms | Multi-factor calculation |
| Recommendation | Model inference | <100ms | GRU4Rec on CPU |
| Fairness audit | Full scan | ~500ms | Runs every 5 min (async) |
| End-to-end | Event→Price→Rec→Dashboard | <300ms | Acceptable latency |
| Dashboard | Page load | <2 sec | React/Next.js optimization |
| WebSocket | Event stream | <1 sec | Live updates |

---

## Failure & Fallback Scenarios

### Scenario 1: Feast down / Redis unreachable
```
Action:
- Backend #1 catches exception
- Falls back to cached features in memory (last known)
- OR uses default features (engagement_score=0.5, etc.)
- Pricing still works (uses default, less personalized)
- Alert sent to lead
```

### Scenario 2: GRU4Rec model not trained
```
Action:
- Backend #2 catches model load error
- Uses heuristic recommendations:
  - Top products by category popularity
  - Time-of-day based filtering
  - No personalization, but still functional
```

### Scenario 3: Kafka consumer lag >5 min
```
Action:
- Kafka consumer lag metric monitored
- If lag > threshold:
  - Increase consumer parallelism (more partitions)
  - OR reduce event batch size
  - Alert to Backend #1
```

---

**Architecture complete! Ready for implementation.** 🚀

