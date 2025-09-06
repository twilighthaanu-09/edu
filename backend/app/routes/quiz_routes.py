"""
app/routes/quiz_routes.py
Provides /quiz endpoint for generating quizzes.
"""
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from typing import Optional
from app.services import gemini_client, cache
import hashlib
import os

router = APIRouter()

class QuizRequest(BaseModel):
    user_id: Optional[str] = "anon"
    topic: str
    level: str = "beginner"
    n: int = 10
    mix: str = "70-20-10"

def _make_quiz_cache_key(req: QuizRequest) -> str:
    base = f"quiz:{req.topic}:{req.level}:{req.n}:{req.mix}"
    h = hashlib.sha1(base.encode()).hexdigest()[:8]
    return f"{base}:{h}"

@router.post("/quiz")
def get_quiz(req: QuizRequest):
    # quota check
    if not cache.quota_increment_and_check(req.user_id):
        raise HTTPException(status_code=429, detail="Daily free quota exceeded. Upgrade to Pro.")
    
    key = _make_quiz_cache_key(req)
    cached = cache.cache_get(key)
    if cached:
        return {"cached": True, "quiz": cached}
    
    # generate via Gemini
    quiz = gemini_client.generate_quiz(req.topic, req.level, req.n, req.mix)
    
    # basic validation
    if not isinstance(quiz, dict) or "mcqs" not in quiz:
        quiz = {
            "mcqs": [{"q": "Sample question?", "options": ["A", "B", "C", "D"], "answer_index": 0, "explanation": "Sample explanation", "difficulty": "easy"}],
            "short": [],
            "coding": []
        }
    
    cache.cache_set(key, quiz, ttl=int(os.getenv("CACHE_QUIZ_TTL", "604800")))
    return {"cached": False, "quiz": quiz}
