"""
app/main_simple.py
Simplified FastAPI entrypoint without pydantic dependencies.
"""
from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
import uvicorn
import os
import json

app = FastAPI(title="EduNext Backend (dev_mode)")

# Add CORS middleware
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # Allows all origins
    allow_credentials=True,
    allow_methods=["*"],  # Allows all methods
    allow_headers=["*"],  # Allows all headers
)

@app.get("/health")
def health():
    return {"status": "ok"}

@app.get("/")
def root():
    return {"message": "EduNext AI Learning Hub API", "version": "1.0.0", "dev_mode": os.getenv("DEV_MODE", "true")}

@app.post("/api/lesson")
def get_lesson(request: dict):
    # Mock lesson response for testing
    lesson = {
        "title": request.get("chapter", "Sample Lesson"),
        "summary": "This is a sample lesson generated in dev mode.",
        "sections": [
            {
                "heading": "Introduction",
                "content": f"Welcome to {request.get('chapter', 'this lesson')}. This is a comprehensive guide."
            },
            {
                "heading": "Key Concepts",
                "content": "We'll cover the fundamental concepts and their applications."
            }
        ],
        "key_concepts": ["Concept 1", "Concept 2", "Concept 3"],
        "example_problems": [
            {
                "problem": "Sample problem statement",
                "solution": "Step-by-step solution"
            }
        ],
        "practice_questions": ["Question 1", "Question 2", "Question 3"]
    }
    
    return {"cached": False, "lesson": lesson}

@app.post("/api/quiz")
def get_quiz(request: dict):
    # Mock quiz response for testing
    quiz = {
        "mcqs": [
            {
                "q": "What is the capital of France?",
                "options": ["London", "Paris", "Berlin", "Madrid"],
                "answer_index": 1,
                "explanation": "Paris is the capital and largest city of France.",
                "difficulty": "easy"
            }
        ],
        "short": [],
        "coding": []
    }
    
    return {"cached": False, "quiz": quiz}

@app.post("/api/tutor")
def chat_with_tutor(request: dict):
    # Mock tutor response for testing
    message = request.get("message", "")
    reply = f"DEV ECHO: I received your message: '{message}'. In production, I would provide AI-powered tutoring assistance."
    
    return {
        "session_id": request.get("session_id"),
        "reply": reply,
        "user_id": request.get("user_id", "anon")
    }

if __name__ == "__main__":
    host = os.getenv("FASTAPI_HOST", "0.0.0.0")
    port = int(os.getenv("FASTAPI_PORT", "8000"))
    uvicorn.run("app.main_simple:app", host=host, port=port, reload=True)
