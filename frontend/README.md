# React/Next.js Frontend - Dashboard

## Role: Frontend Engineer

### Responsibilities
1. Build React/Next.js dashboard
2. Real-time pricing heatmap component
3. Fairness scorecard component
4. A/B test comparison UI
5. WebSocket integration for live updates

### Project Structure
```
frontend/
├── src/
│   ├── pages/
│   │   ├── index.tsx              # Home
│   │   ├── dashboard.tsx          # Main dashboard
│   │   └── _app.tsx
│   ├── components/
│   │   ├── PricingHeatmap.tsx     # Product grid with prices
│   │   ├── FairnessScorecard.tsx  # Bias detection metrics
│   │   ├── ABTestComparison.tsx   # Strategy comparison
│   │   ├── EventStream.tsx        # Live events
│   │   └── RevenueImpact.tsx      # ROI display
│   ├── hooks/
│   │   ├── useFetchFeatures.ts
│   │   ├── useLiveUpdates.ts      # WebSocket
│   │   └── usePricing.ts
│   └── services/
│       ├── api.ts                 # API client
│       └── websocket.ts           # WS client
└── public/
    └── assets/
```

### Key Components

#### 1. PricingHeatmap.tsx
- Display 500 products in grid
- Color-coded by price change (red=↑, green=↓, blue=static)
- Show base_price → final_price transition
- Real-time updates via WebSocket

#### 2. FairnessScorecard.tsx
- Pricing variance by segment (high/medium/low)
- Bias flags (highlight anomalies)
- Fairness score: % of prices passing audit
- Target: 99%+ fairness

#### 3. ABTestComparison.tsx
- Toggle between 2 pricing strategies
- Show metrics side-by-side:
  - Conversion rate
  - Average Order Value (AOV)
  - Profit margin
  - Est. revenue uplift

#### 4. EventStream.tsx
- Live Kafka events flowing in
- User clicks → product view → price update → recommendation

#### 5. RevenueImpact.tsx
- Estimated ROI vs. static pricing
- Target: 5-10% AOV uplift
- Confidence interval (10th, 50th, 90th percentiles)

### Quick Start
```bash
npm install
npm run dev
# Open http://localhost:3000
```

### API Integration
- GET `/api/v1/features/{user_id}` - Fetch user features
- POST `/api/v1/price-product` - Get dynamic price
- GET `/api/v1/recommend/{user_id}` - Recommendations
- GET `/api/v1/fairness/audit` - Fairness metrics
- WebSocket: `ws://localhost:8000/ws/events` - Live updates

