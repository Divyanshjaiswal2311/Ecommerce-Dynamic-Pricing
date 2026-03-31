# FastAPI Backend - E-Commerce Pricing Engine

## Role: Backend Engineers #1 & #2

### Backend #1 Responsibilities
- Kafka consumer for event ingestion
- Feast feature store client
- Feature retrieval API
- Sub-second latency optimization

### Backend #2 Responsibilities  
- Dynamic pricing engine
- GRU4Rec recommendation service
- A/B testing framework
- API response formatting

### Project Structure
```
backend/
├── main.py
├── requirements.txt
├── docker/
│   └── Dockerfile
├── app/
│   ├── config.py
│   ├── services/
│   ├── api/
│   ├── models/
│   └── utils/
└── tests/
```

### Quick Start
```bash
pip install -r requirements.txt
python main.py
```

### API Endpoints
- GET `/api/v1/features/{user_id}` - Retrieve user features
- POST `/api/v1/price-product` - Get dynamic price
- GET `/api/v1/recommend/{user_id}` - Get recommendations
- GET `/api/v1/fairness/audit` - Fairness metrics

