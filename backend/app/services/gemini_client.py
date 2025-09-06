"""
app/services/gemini_client.py
Simple Gemini client wrapper with dev_mode support and robust JSON extraction.
"""
import os
import json
import re
import time
from typing import Any, Dict, Optional
import httpx

GEMINI_KEY = os.getenv("GEMINI_API_KEY")
GEMINI_MODEL = os.getenv("GEMINI_MODEL", "gemini-1.5-flash")
DEV_MODE = os.getenv("DEV_MODE", "true").lower() == "true"

DEFAULT_TIMEOUT = 20.0
RETRY_COUNT = 2
RETRY_BACKOFF = 1.5

class GeminiClientError(Exception):
    pass

def _extract_json_like(text: str) -> Optional[str]:
    """
    Try to extract the first JSON object/array from free text.
    """
    # attempt to locate {...} or [...]
    m = re.search(r"(\{(?:[^{}]|(?R))*\})", text, flags=re.DOTALL)
    if m:
        return m.group(1)
    m2 = re.search(r"(\[(?:[^\[\]]|(?R))*\])", text, flags=re.DOTALL)
    if m2:
        return m2.group(1)
    return None

def _call_gemini(prompt: str, max_output_tokens: int = 1024) -> Dict[str, Any]:
    if DEV_MODE:
        # Deterministic stub for dev: short JSON shaped like lesson/quiz responses
        return {"candidates":[{"content":{"parts":[{"text": json.dumps({
            "title":"DEV: Sample Lesson",
            "summary":"This is a developer-mode sample lesson.",
            "sections":[{"heading":"Intro","content":"Dev mode content."}],
            "key_concepts":["dev sample"],
            "example_problems":[{"problem":"1+1","solution":"2"}],
            "practice_questions":["What is 1+1?"]
        })}]}}]}
    url = f"https://generativelanguage.googleapis.com/v1beta/models/{GEMINI_MODEL}:generateText?key={GEMINI_KEY}"
    payload = {
        "prompt": {"text": prompt},
        "temperature": 0.0,
        "maxOutputTokens": max_output_tokens
    }
    headers = {"Content-Type":"application/json"}
    last_err = None
    for attempt in range(RETRY_COUNT+1):
        try:
            with httpx.Client(timeout=DEFAULT_TIMEOUT) as client:
                r = client.post(url, json=payload, headers=headers)
                r.raise_for_status()
                return r.json()
        except Exception as e:
            last_err = e
            time.sleep(RETRY_BACKOFF * (attempt+1))
    raise GeminiClientError(f"Gemini request failed after retries: {last_err}")

def generate_lesson(board: str, class_or_exam: str, subject: str, chapter: str, level: str) -> Dict[str, Any]:
    """
    Generate a lesson JSON using the lesson prompt template.
    Returns parsed dict (keys as in lesson_prompt.md). Raises GeminiClientError on failure.
    """
    prompt = f"""
You are an expert teacher. Return ONLY valid JSON as described:
{{"title":"", "summary":"", "sections":[{{"heading":"", "content":""}}], "key_concepts":[], "example_problems":[{{"problem":"", "solution":""}}], "practice_questions": []}}
Board: {board}
Class/Exam: {class_or_exam}
Subject: {subject}
Chapter: {chapter}
Level: {level}
Constraints: summary ≤ 180 chars, 3-6 sections, section content ≤ 500 chars, 2 example_problems.
"""
    raw = _call_gemini(prompt)
    # robustly extract text
    try:
        # navigate known shapes
        candidate = raw.get("candidates", [])[0]
        # support v1beta shapes: candidate["content"]["parts"][0]["text"]
        text = candidate.get("content", {}).get("parts", [])[0].get("text")
    except Exception:
        # fallback to stringifying
        text = json.dumps(raw)
    # try parse JSON directly
    try:
        parsed = json.loads(text)
        return parsed
    except Exception:
        # try to extract JSON substring
        js = _extract_json_like(text)
        if js:
            try:
                return json.loads(js)
            except Exception:
                pass
    # final fallback: minimal safe structure
    return {
        "title": chapter,
        "summary": "Auto-generated summary not available.",
        "sections": [{"heading":"Lesson", "content": text[:400]}],
        "key_concepts": [],
        "example_problems": [],
        "practice_questions": []
    }

def generate_quiz(topic: str, level: str, n: int = 10, mix: str = "70-20-10") -> Dict[str, Any]:
    prompt = f"""
Produce JSON ONLY according to the schema:
{{"mcqs":[{{"q":"","options":[],"answer_index":0,"explanation":"","difficulty":""}}],"short":[],"coding":[]}}
Topic: {topic}
Level: {level}
N: {n}
Mix: {mix}
"""
    raw = _call_gemini(prompt)
    try:
        candidate = raw.get("candidates", [])[0]
        text = candidate.get("content", {}).get("parts", [])[0].get("text")
        parsed = json.loads(text)
        return parsed
    except Exception:
        js = _extract_json_like(json.dumps(raw))
        if js:
            try:
                return json.loads(js)
            except Exception:
                pass
    # fallback: return a single sample MCQ
    return {"mcqs":[{"q":"Sample Q: 1+1?","options":["1","2","3","4"],"answer_index":1,"explanation":"2 is correct","difficulty":"easy"}],"short":[],"coding":[]}

def chat_message(session_id: Optional[str], message: str) -> Dict[str, Any]:
    """
    Simple chat wrapper. In DEV_MODE returns echo. In production uses Gemini chat / generate endpoint.
    """
    if DEV_MODE:
        return {"reply": f"DEV ECHO: {message}"}
    prompt = f"EduNext Tutor. Conversation session: {session_id}\nUser: {message}\nTutor:"
    raw = _call_gemini(prompt, max_output_tokens=512)
    try:
        candidate = raw.get("candidates", [])[0]
        text = candidate.get("content", {}).get("parts", [])[0].get("text")
        return {"reply": text}
    except Exception:
        return {"reply":"Sorry, couldn't generate an answer."}
