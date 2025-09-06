"""
app/routes/lesson_routes.py
Provides /lesson endpoint with caching and quota check.
"""
from fastapi import APIRouter, HTTPException, Depends, Request
from pydantic import BaseModel
from typing import Optional
from app.services import gemini_client, cache
import hashlib
import os

router = APIRouter()

class LessonRequest(BaseModel):
    user_id: Optional[str] = "anon"
    board: str
    class_or_exam: str
    subject: str
    chapter: str
    level: str = "beginner"

def _make_cache_key(req: LessonRequest) -> str:
    base = f"course:{req.board}:{req.class_or_exam}:{req.subject}:{req.chapter}:lvl:{req.level}"
    # stable hash for long keys
    h = hashlib.sha1(base.encode()).hexdigest()[:8]
    return f"{base}:{h}"

@router.post("/lesson")
def get_lesson(req: LessonRequest):
    # quota check
    if not cache.quota_increment_and_check(req.user_id):
        raise HTTPException(status_code=429, detail="Daily free quota exceeded. Upgrade to Pro.")
    key = _make_cache_key(req)
    cached = cache.cache_get(key)
    if cached:
        return {"cached": True, "lesson": cached}
    # generate via Gemini
    lesson = gemini_client.generate_lesson(req.board, req.class_or_exam, req.subject, req.chapter, req.level)
    # basic validation: ensure keys exist
    if not isinstance(lesson, dict) or "title" not in lesson:
        # fallback minimal
        lesson = {"title": req.chapter, "summary":"Auto-generated fallback", "sections":[{"heading":"Lesson","content":"Content not available."}], "key_concepts":[], "example_problems":[], "practice_questions":[]}
    cache.cache_set(key, lesson, ttl=int(os.getenv("CACHE_LESSON_TTL", "2592000")))
    return {"cached": False, "lesson": lesson}
