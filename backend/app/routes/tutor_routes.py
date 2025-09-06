"""
app/routes/tutor_routes.py
Provides /tutor endpoint for AI chat functionality.
"""
from fastapi import APIRouter, HTTPException
from pydantic import BaseModel
from typing import Optional
from app.services import gemini_client, cache
import os

router = APIRouter()

class TutorRequest(BaseModel):
    user_id: Optional[str] = "anon"
    session_id: Optional[str] = None
    message: str

@router.post("/tutor")
def chat_with_tutor(req: TutorRequest):
    # quota check
    if not cache.quota_increment_and_check(req.user_id):
        raise HTTPException(status_code=429, detail="Daily free quota exceeded. Upgrade to Pro.")
    
    # generate response via Gemini
    response = gemini_client.chat_message(req.session_id, req.message)
    
    return {
        "session_id": req.session_id,
        "reply": response.get("reply", "Sorry, couldn't generate a response."),
        "user_id": req.user_id
    }
