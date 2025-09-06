"""
tests/test_api.py
Integration tests for FastAPI endpoints.
"""
import pytest
from fastapi.testclient import TestClient
from app.main import app

client = TestClient(app)

def test_health_endpoint():
    """Test health check endpoint."""
    response = client.get("/health")
    assert response.status_code == 200
    assert response.json()["status"] == "ok"

def test_root_endpoint():
    """Test root endpoint returns API info."""
    response = client.get("/")
    assert response.status_code == 200
    data = response.json()
    assert "message" in data
    assert "EduNext" in data["message"]

def test_lesson_endpoint():
    """Test lesson generation endpoint."""
    lesson_data = {
        "board": "NCERT",
        "class_or_exam": "Class 10",
        "subject": "Math",
        "chapter": "Algebra",
        "level": "beginner",
        "user_id": "test_user"
    }
    
    response = client.post("/api/lesson", json=lesson_data)
    assert response.status_code == 200
    
    data = response.json()
    assert "cached" in data
    assert "lesson" in data
    assert isinstance(data["lesson"], dict)
    assert "title" in data["lesson"]

def test_quiz_endpoint():
    """Test quiz generation endpoint."""
    quiz_data = {
        "topic": "Algebra",
        "level": "beginner",
        "n": 5,
        "user_id": "test_user"
    }
    
    response = client.post("/api/quiz", json=quiz_data)
    assert response.status_code == 200
    
    data = response.json()
    assert "cached" in data
    assert "quiz" in data
    assert isinstance(data["quiz"], dict)
    assert "mcqs" in data["quiz"]

def test_tutor_endpoint():
    """Test AI tutor endpoint."""
    tutor_data = {
        "message": "Explain algebra",
        "user_id": "test_user"
    }
    
    response = client.post("/api/tutor", json=tutor_data)
    assert response.status_code == 200
    
    data = response.json()
    assert "reply" in data
    assert "user_id" in data
    assert data["user_id"] == "test_user"
