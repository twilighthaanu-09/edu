"""
app/models/schemas.py
Pydantic models for API request/response validation.
"""
from pydantic import BaseModel, Field
from typing import Optional, List, Dict, Any
from datetime import datetime

# Lesson Models
class LessonRequest(BaseModel):
    user_id: Optional[str] = "anon"
    board: str = Field(..., description="Educational board (NCERT, CBSE, etc.)")
    class_or_exam: str = Field(..., description="Class level or exam type")
    subject: str = Field(..., description="Subject name")
    chapter: str = Field(..., description="Chapter or topic name")
    level: str = Field(default="beginner", description="Difficulty level")

class LessonSection(BaseModel):
    heading: str
    content: str

class ExampleProblem(BaseModel):
    problem: str
    solution: str

class LessonResponse(BaseModel):
    title: str
    summary: str
    sections: List[LessonSection]
    key_concepts: List[str]
    example_problems: List[ExampleProblem]
    practice_questions: List[str]

class LessonApiResponse(BaseModel):
    cached: bool
    lesson: LessonResponse

# Quiz Models
class QuizRequest(BaseModel):
    user_id: Optional[str] = "anon"
    topic: str = Field(..., description="Quiz topic")
    level: str = Field(default="beginner", description="Difficulty level")
    n: int = Field(default=10, ge=1, le=50, description="Number of questions")
    mix: str = Field(default="70-20-10", description="Question type mix (MCQ-Short-Coding)")

class MCQQuestion(BaseModel):
    q: str = Field(..., description="Question text")
    options: List[str] = Field(..., min_items=2, max_items=6, description="Answer options")
    answer_index: int = Field(..., ge=0, description="Index of correct answer")
    explanation: str = Field(..., description="Explanation of correct answer")
    difficulty: str = Field(..., description="Question difficulty level")

class ShortAnswerQuestion(BaseModel):
    q: str = Field(..., description="Question text")
    answer: str = Field(..., description="Expected answer")
    difficulty: str = Field(..., description="Question difficulty level")

class CodingQuestion(BaseModel):
    q: str = Field(..., description="Problem statement")
    language: str = Field(..., description="Programming language")
    test_cases: List[str] = Field(..., description="Input test cases")
    expected_outputs: List[str] = Field(..., description="Expected outputs")
    difficulty: str = Field(..., description="Question difficulty level")

class QuizContent(BaseModel):
    mcqs: List[MCQQuestion]
    short: List[ShortAnswerQuestion]
    coding: List[CodingQuestion]

class QuizApiResponse(BaseModel):
    cached: bool
    quiz: QuizContent

# Tutor Models
class TutorRequest(BaseModel):
    user_id: Optional[str] = "anon"
    session_id: Optional[str] = Field(None, description="Chat session identifier")
    message: str = Field(..., min_length=1, max_length=1000, description="User message")

class TutorResponse(BaseModel):
    session_id: Optional[str]
    reply: str
    user_id: str

# User Models
class User(BaseModel):
    id: str
    name: str
    email: str
    subscription_level: str = "free"
    created_at: datetime
    last_active: Optional[datetime] = None

class UserProgress(BaseModel):
    user_id: str
    course_id: str
    completed_lessons: List[str]
    quiz_scores: Dict[str, int]
    total_time_spent: int  # in minutes
    last_updated: datetime

# Leaderboard Models
class LeaderboardEntry(BaseModel):
    user_id: str
    username: str
    score: int
    rank: int
    category: str

class LeaderboardResponse(BaseModel):
    entries: List[LeaderboardEntry]
    total_users: int
    category: str

# Health Check
class HealthResponse(BaseModel):
    status: str
    timestamp: datetime
    services: Dict[str, str]

# Error Models
class ErrorResponse(BaseModel):
    error: str
    detail: Optional[str] = None
    status_code: int
