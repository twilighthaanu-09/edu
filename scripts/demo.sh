#!/bin/bash

# EduNext Demo Script
echo "🚀 EduNext AI Learning Hub - Demo Script"
echo "========================================"

# Check if Docker is running
if ! docker info > /dev/null 2>&1; then
    echo "❌ Docker is not running. Please start Docker and try again."
    exit 1
fi

echo "✅ Docker is running"

# Start services
echo "🐳 Starting services with docker-compose..."
docker-compose up --build -d

# Wait for services to be ready
echo "⏳ Waiting for services to start..."
sleep 10

# Test health endpoint
echo "🔍 Testing health endpoint..."
curl -s http://localhost:8000/health | jq . || echo "Health check failed"

# Test lesson endpoint
echo "📚 Testing lesson generation..."
curl -X POST http://localhost:8000/api/lesson \
  -H "Content-Type: application/json" \
  -d '{
    "board": "NCERT",
    "class_or_exam": "Class 10",
    "subject": "Math", 
    "chapter": "Quadratic Equations",
    "level": "beginner",
    "user_id": "demo_user"
  }' | jq .

# Test quiz endpoint
echo "🧠 Testing quiz generation..."
curl -X POST http://localhost:8000/api/quiz \
  -H "Content-Type: application/json" \
  -d '{
    "topic": "Quadratic Equations",
    "level": "beginner",
    "n": 5,
    "user_id": "demo_user"
  }' | jq .

# Test tutor endpoint
echo "🤖 Testing AI tutor..."
curl -X POST http://localhost:8000/api/tutor \
  -H "Content-Type: application/json" \
  -d '{
    "message": "Explain quadratic equations",
    "user_id": "demo_user"
  }' | jq .

echo ""
echo "✅ Demo completed! Services are running at:"
echo "   - Backend API: http://localhost:8000"
echo "   - API Docs: http://localhost:8000/docs"
echo "   - Redis: localhost:6379"
echo "   - PostgreSQL: localhost:5432"
echo ""
echo "To stop services: docker-compose down"
echo "To view logs: docker-compose logs -f"
