# 36-Hour Sync Schedule & Checkpoints

## Team Sync Every 4 Hours

### Hour 0: Kickoff (All)
**Duration**: 30 min
**Agenda**:
- Review architecture & data flow
- Assign primary files per person
- Confirm tech stack & deployment approach
- Q&A on project scope

**Deliverables**:
- ✅ All folders created
- ✅ Environments set up
- ✅ Docker containers accessible

---

### Hour 4: Data & Infrastructure Checkpoint
**Duration**: 20 min
**Owner**: Data/ML Engineer + Backend #1

**Data/ML Status**:
- ✅ 10M synthetic events generated (Parquet format)
- ✅ Event schema finalized (user_id, product_id, event_type, etc.)
- ✅ Data loader script ready (produces to Kafka)
- ✅ 5 user segments defined with elasticity profiles
- Sample: "High-spenders accept 10% price increase"

**Backend #1 Status**:
- ✅ Kafka topic created: `clickstream-events`
- ✅ Consumer skeleton built (reads from topic)
- ✅ Feast repository initialized
- ✅ Feature schemas defined

**Blocker Check**:
- [ ] Kafka not starting? → Check Docker logs
- [ ] Data format issues? → Validate schema with team

---

### Hour 8: Backend & Feature Store Checkpoint
**Duration**: 20 min
**Owner**: Backend #1 + Backend #2

**Backend #1 Status**:
- ✅ Kafka consumer functional (ingesting 100 events/sec for testing)
- ✅ Feature computation pipeline working (session_engagement_score, category_affinity)
- ✅ Feast integration live (loading features to Redis)
- ✅ Feature API endpoint: GET `/api/v1/features/{user_id}` responding <100ms
- ✅ Test with mock requests: `curl http://localhost:8000/api/v1/features/user_123`

**Backend #2 Status**:
- ✅ FastAPI skeleton with pricing service structure
- ✅ Pricing endpoint ready for logic: POST `/api/v1/price-product`
- ✅ Input schema defined (product_id, user_id, inventory, competitor_price)
- ✅ Output schema defined (final_price, reasoning_chain)

**Blocker Check**:
- [ ] Feast not finding Redis? → Verify Redis URL in .env
- [ ] Latency >100ms? → Profile with cProfile; likely Kafka I/O

---

### Hour 12: Pricing Engine & ML Model Checkpoint
**Duration**: 20 min
**Owner**: Backend #2 + Data/ML Engineer

**Backend #2 Status**:
- ✅ Pricing algorithm implemented
  - Demand velocity factor (views/purchases last 5min)
  - Inventory discount (% reduction if stock critical)
  - Competitor parity enforcement
  - Segment elasticity multiplier
- ✅ Formula: `final_price = base_price × (1 + demand_lift) × (1 - inventory_discount) × segment_multiplier`
- ✅ Endpoint tested: returns price in <150ms
- ✅ Sample response:
  ```json
  {
    "final_price": 47.50,
    "reasoning": {
      "demand_lift": 0.15,
      "inventory_discount": 0.10,
      "segment_multiplier": 1.0
    }
  }
  ```

**Data/ML Status**:
- ✅ GRU4Rec model training started (or heuristic fallback ready)
- ✅ Training complete or in final epoch
- ✅ Validation accuracy measured (targeting >25% CTR)
- ✅ Model checkpoint saved to `/data/models/checkpoints/gru4rec_model.pt`
- ✅ Cold-start strategy ready (category popularity fallback)

**Blocker Check**:
- [ ] Model training slow? → Use smaller batch size; 5 epochs minimum
- [ ] Pricing logic complex? → Simplify to MVP; add features later

---

### Hour 16: Fairness Audit & Dashboard Prototype Checkpoint
**Duration**: 20 min
**Owner**: You (Lead) + Frontend Engineer

**Lead (Fairness) Status**:
- ✅ Fairness audit service built
- ✅ Detects pricing variance >5% across segments
- ✅ Generates fairness report: `{user_segment, product_id, price, fairness_score, flagged_bias}`
- ✅ Endpoint: GET `/api/v1/fairness/audit` returns metrics
- ✅ Sample: "0 bias flags detected in last 1000 transactions"

**Frontend Status**:
- ✅ Next.js project scaffolded, pages created
- ✅ PricingHeatmap component skeleton (grid of products)
- ✅ FairnessScorecard component skeleton (metrics display)
- ✅ ABTestComparison component skeleton (toggle UI)
- ✅ Fetching data from API endpoints (hardcoded mock data acceptable)
- ✅ Real-time updates not yet required

**Blocker Check**:
- [ ] Fairness metrics not clear? → Define per-segment pricing variance formula
- [ ] Dashboard not connecting to API? → Check NEXT_PUBLIC_API_URL in .env

---

### Hour 20: Integration & Full End-to-End Checkpoint
**Duration**: 25 min
**Owner**: All (Led by You)

**Integration Status**:
- ✅ Kafka → Backend consumer → Feast → Pricing → Dashboard flow working
- ✅ Backend #1 consuming 1K events/sec from Kafka
- ✅ Features retrievable from Feast (<100ms)
- ✅ Pricing decisions made in <150ms
- ✅ Recommendation API responding
- ✅ Dashboard displaying live data (via API polling or WebSocket)

**End-to-End Test**:
```
Generate 1 synthetic event → 
Consume in Backend → 
Compute features → 
Store in Feast → 
Fetch features → 
Calculate price → 
Get recommendation → 
Display on dashboard
```
Target: 300ms total latency

**Blocker Check**:
- [ ] Services not communicating? → Check docker-compose network
- [ ] Dashboard blank? → Check browser console for API errors
- [ ] Latency >300ms? → Identify bottleneck with timing logs

---

### Hour 24: Stress Test & Feature Completion Checkpoint
**Duration**: 25 min
**Owner**: All

**Stress Test Results**:
- ✅ Ran 100K events through full pipeline
- ✅ No memory leaks or crashes
- ✅ Latency remained stable (<200ms)
- ✅ Throughput achieved: >50K events/sec (target: 100K)
- ✅ Redis and Postgres not overwhelmed

**Feature Completion**:
- ✅ All 3 dashboard views functional
- ✅ All 4 API endpoints working
- ✅ Fairness audit running every 5 min
- ✅ A/B test toggle working (shows 2 strategies)
- ✅ Revenue uplift estimate calculated and displayed

**Metrics Baseline**:
- ✅ Recommendation CTR: ___ % (target: >25%)
- ✅ Pricing fairness: ___ % (target: >99%)
- ✅ Average latency: ___ ms (target: <200ms)

---

### Hour 28: Demo Script & Documentation Checkpoint
**Duration**: 30 min
**Owner**: You (Lead) + Frontend

**Demo Script Ready**:
- ✅ 3-minute flow documented:
  1. Show live Kafka events (30 sec)
  2. Trigger price update (30 sec)
  3. Explain pricing logic & fairness (30 sec)
  4. Show recommendations (30 sec)
  5. Display revenue impact (30 sec)
- ✅ Demo data preloaded and tested
- ✅ All UI elements responsive, no lag

**Documentation Complete**:
- ✅ README.md with setup guide
- ✅ ARCHITECTURE.md with diagrams
- ✅ API_DOCS.md with all endpoints
- ✅ DEPLOYMENT.md for judges
- ✅ Code comments throughout (focus: pricing + fairness logic)

**Slides Prepared**:
- ✅ Problem statement (1 slide)
- ✅ Architecture (1 slide)
- ✅ Key results (latency, fairness, revenue uplift) (1 slide)
- ✅ Demo walkthrough (1 slide)
- ✅ Differentiators (fairness-first, sub-200ms) (1 slide)

---

### Hour 32: Final Polish & Testing Checkpoint
**Duration**: 30 min
**Owner**: All

**Code Quality**:
- ✅ No linting errors (Python black, TypeScript eslint)
- ✅ All functions have docstrings
- ✅ Error handling for edge cases
- ✅ Logging in place for debugging

**UI/UX Polish**:
- ✅ Dashboard responsive on mobile
- ✅ No console errors
- ✅ Smooth animations (price changes, heatmap updates)
- ✅ Clear labels and units

**Final Testing**:
- ✅ Cold start (fresh containers): all services boot <2 min
- ✅ Data reload: can regenerate synthetic data without issues
- ✅ Demo runs 3 times without crashes
- ✅ Latency benchmarks verified

---

### Hour 35: Demo Execution & Presentation
**Duration**: 40 min
**Owner**: You (Lead)

**Pre-Demo Checklist**:
- [ ] All containers running: `docker-compose ps`
- [ ] Kafka flowing 1K events/sec
- [ ] Dashboard displaying live data
- [ ] No errors in logs
- [ ] Demo script ready (printed or on 2nd monitor)

**Demo Flow** (3–5 minutes):
1. **Problem**: Cloud pricing complexity, fairness concerns
2. **Solution**: Real-time dynamic pricing + fairness audit
3. **Live Demo**:
   - Show Kafka event stream in real-time
   - Trigger demand spike → watch price update (with reasoning)
   - Show fairness scorecard (0 bias detected)
   - Recommend products to user (GRU4Rec model)
   - Display revenue uplift estimate (5–10%)
4. **Results**: Latency metrics, recommendation accuracy, fairness scores
5. **Differentiators**: Fairness-first approach, sub-200ms latency, production-grade architecture

**Q&A Preparation**:
- [ ] Be ready to explain: pricing formula, fairness audit, recommendation model
- [ ] Have metrics visible: latency graphs, fairness dashboard, revenue uplift
- [ ] Know limitations: single Kafka broker (for hackathon), simplified data

---

## Contingency Plan

### If Behind Schedule
**Hour 12 (Pricing not done)**:
- Use simplified pricing: `final_price = base_price × (1 + 0.1 * demand_velocity)`
- Add complexity later

**Hour 16 (Dashboard not live)**:
- Show API responses in Postman instead of UI
- Build UI for final hours

**Hour 24 (Model not trained)**:
- Use heuristic recommendations: top products by category popularity
- Heuristics are production-grade and get good results

### If Services Crashing
- Reduce event throughput: generate 1M events instead of 10M
- Reduce model complexity: use simpler heuristic for recommendations
- Deploy single service at a time (don't start all at hour 0)

### If Latency Too High
- Profile with cProfile: find slow function
- Cache aggressively: pre-compute popular features
- Reduce model inference size: quantize GRU4Rec to int8

---

## Success Criteria (End-of-Hackathon)

| Criterion | Target | Pass/Fail |
|-----------|--------|-----------|
| System runs without crashes | 99% uptime | ✅ |
| E2E latency <200ms | <200ms | ✅ |
| Recommendation accuracy | >25% CTR | ✅ |
| Fairness (no bias) | >99% fair pricing | ✅ |
| Revenue uplift | 5–10% AOV increase | ✅ |
| Code quality | Well-documented | ✅ |
| Demo smooth | No errors during demo | ✅ |
| Slides clear | Problem, architecture, results | ✅ |

---

**Remember**: Focus on depth, not breadth. It's better to have 1 polished, working feature than 5 half-baked ones. **Judges care about measurable impact.**

Good luck! 🚀

