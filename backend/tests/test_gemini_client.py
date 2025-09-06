"""
tests/test_gemini_client.py
Unit tests for Gemini client in DEV_MODE.
"""
import os
import pytest
from app.services.gemini_client import generate_lesson, generate_quiz, chat_message

# Ensure DEV_MODE is enabled for tests
os.environ["DEV_MODE"] = "true"

def test_generate_lesson_dev_mode():
    """Test lesson generation in DEV_MODE returns expected structure."""
    lesson = generate_lesson("NCERT", "Class 10", "Math", "Algebra", "beginner")
    
    # Verify required keys exist
    assert isinstance(lesson, dict)
    assert "title" in lesson
    assert "summary" in lesson
    assert "sections" in lesson
    assert "key_concepts" in lesson
    assert "example_problems" in lesson
    assert "practice_questions" in lesson
    
    # Verify data types
    assert isinstance(lesson["sections"], list)
    assert isinstance(lesson["key_concepts"], list)
    assert isinstance(lesson["example_problems"], list)
    assert isinstance(lesson["practice_questions"], list)
    
    # Verify sections structure
    if lesson["sections"]:
        section = lesson["sections"][0]
        assert "heading" in section
        assert "content" in section

def test_generate_quiz_dev_mode():
    """Test quiz generation in DEV_MODE returns expected structure."""
    quiz = generate_quiz("Algebra", "beginner", 5)
    
    # Verify required keys exist
    assert isinstance(quiz, dict)
    assert "mcqs" in quiz
    assert "short" in quiz
    assert "coding" in quiz
    
    # Verify data types
    assert isinstance(quiz["mcqs"], list)
    assert isinstance(quiz["short"], list)
    assert isinstance(quiz["coding"], list)
    
    # Verify MCQ structure if present
    if quiz["mcqs"]:
        mcq = quiz["mcqs"][0]
        assert "q" in mcq
        assert "options" in mcq
        assert "answer_index" in mcq
        assert "explanation" in mcq
        assert "difficulty" in mcq

def test_chat_message_dev_mode():
    """Test chat message in DEV_MODE returns echo response."""
    response = chat_message("test_session", "Hello AI tutor")
    
    assert isinstance(response, dict)
    assert "reply" in response
    assert "DEV ECHO:" in response["reply"]

def test_generate_lesson_fallback():
    """Test lesson generation handles malformed responses gracefully."""
    # This should work even with malformed Gemini responses
    lesson = generate_lesson("TEST", "TEST", "TEST", "TEST", "TEST")
    
    assert isinstance(lesson, dict)
    assert "title" in lesson
    assert "summary" in lesson
    assert "sections" in lesson
