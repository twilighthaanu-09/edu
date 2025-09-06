# EduNext: AI Learning Hub

A fullstack AI-powered learning platform with Flutter frontend and FastAPI backend, integrated with Gemini AI for adaptive lessons, quizzes, and tutoring.

## 🚀 Quick Start

### Prerequisites
- Docker and Docker Compose
- Flutter SDK (for mobile development)

### Backend Setup

1. **Start the services:**
```bash
docker-compose up --build
```

2. **Test the API:**
```bash
curl -X POST http://localhost:8000/api/lesson \
  -H "Content-Type: application/json" \
  -d '{
    "board": "NCERT",
    "class_or_exam": "Class 10", 
    "subject": "Math",
    "chapter": "Quadratic Equations",
    "level": "beginner",
    "user_id": "dev"
  }'
```

3. **Check health:**
```bash
curl http://localhost:8000/health
```

## 📁 Project Structure

```
edu/
├── backend/
│   ├── app/
│   │   ├── services/
│   │   │   ├── gemini_client.py    # Gemini AI integration
│   │   │   └── cache.py            # Redis caching
│   │   ├── routes/
│   │   │   ├── lesson_routes.py    # Lesson generation
│   │   │   ├── quiz_routes.py      # Quiz generation  
│   │   │   └── tutor_routes.py     # AI tutoring
│   │   └── main.py                 # FastAPI entrypoint
│   ├── requirements.txt
│   └── Dockerfile
├── frontend/
│   └── flutter_edunext/            # Flutter mobile app
├── docker-compose.yml
├── env.example
└── README.md
```

## 🔧 API Endpoints

### Lessons
- `POST /api/lesson` - Generate adaptive lessons
- `POST /api/quiz` - Generate quizzes
- `POST /api/tutor` - AI chat tutoring

### Health
- `GET /health` - Service health check
- `GET /` - API info

## 🎯 Features

### Core Learning Domains
- **📘 School**: NCERT 6-12 curriculum
- **🏛️ Government Exams**: SSC (CGL, CHSL), UPSC (Pre, Mains, Interview, Optional)
- **💻 Programming**: C, Python, Java (Beginner/Intermediate/Advanced)
- **🤖 AI/ML Courses**: Machine learning fundamentals

### AI-Powered Features
- **Adaptive Lessons**: Dynamic content based on performance
- **Smart Quizzes**: Auto-generated with difficulty adjustment
- **AI Tutor**: Chat-based learning assistance
- **Voice Input**: Speech-to-text integration

### User Management
- **Free Tier**: Limited daily queries (100 calls)
- **Pro Tier**: Unlimited access + mock exams
- **Leaderboards**: Global rankings and peer challenges

## 🛠️ Development

### Backend Development
The backend runs in `DEV_MODE=true` by default, providing:
- Deterministic stub responses (no external API calls)
- Redis caching for performance
- Quota management for free/pro tiers

### Environment Variables
Copy `env.example` to `.env` and configure:
- `GEMINI_API_KEY`: Your Gemini API key
- `DEV_MODE`: Set to "false" for production
- `REDIS_URL`: Redis connection string
- `POSTGRES_URL`: PostgreSQL connection string

### Testing
```bash
# Run backend tests
cd backend
python -m pytest tests/

# Test specific endpoint
curl -X POST http://localhost:8000/api/lesson \
  -H "Content-Type: application/json" \
  -d '{"board":"NCERT","class_or_exam":"Class 10","subject":"Math","chapter":"Algebra","level":"beginner"}'
```

## 🐳 Docker Services

- **Backend**: FastAPI app on port 8000
- **Redis**: Caching and session storage on port 6379  
- **PostgreSQL**: User data and progress on port 5432

## 🔍 Troubleshooting

### Common Issues

1. **Docker Compose fails to start:**
   - Ensure Docker is running
   - Check port conflicts (8000, 6379, 5432)
   - Run `docker-compose down` then `docker-compose up --build`

2. **Redis connection errors:**
   - Verify Redis container is running: `docker ps`
   - Check Redis logs: `docker-compose logs redis`

3. **API returns 429 (quota exceeded):**
   - Reset user quota in Redis: `docker-compose exec redis redis-cli FLUSHDB`
   - Or use different `user_id` in requests

4. **Gemini API errors:**
   - Verify `GEMINI_API_KEY` is set correctly
   - Check API quota limits
   - In DEV_MODE, external calls are disabled

### Logs
```bash
# View all logs
docker-compose logs

# View specific service logs  
docker-compose logs backend
docker-compose logs redis
```

## 📱 Mobile App

The Flutter app provides:
- Cross-platform Android/iOS support
- Modern Material Design UI
- Offline lesson caching
- Voice input for AI tutor
- Real-time leaderboards

## 🚀 Production Deployment

1. Set `DEV_MODE=false` in environment
2. Configure production Redis/PostgreSQL
3. Set up proper API key management
4. Enable HTTPS and security headers
5. Configure monitoring and logging

## 📄 License

MIT License - see LICENSE file for details.
