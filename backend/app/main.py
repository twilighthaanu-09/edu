"""
app/main.py
Entrypoint for dev server.
"""
from fastapi import FastAPI
from app.routes import lesson_routes, quiz_routes, tutor_routes
import uvicorn
import os

app = FastAPI(title="EduNext Backend (dev_mode)")

app.include_router(lesson_routes.router, prefix="/api")
app.include_router(quiz_routes.router, prefix="/api")
app.include_router(tutor_routes.router, prefix="/api")

@app.get("/health")
def health():
    return {"status":"ok"}

@app.get("/")
def root():
    return {"message": "EduNext AI Learning Hub API", "version": "1.0.0", "dev_mode": os.getenv("DEV_MODE", "true")}

if __name__ == "__main__":
    host = os.getenv("FASTAPI_HOST", "0.0.0.0")
    port = int(os.getenv("FASTAPI_PORT", "8000"))
    uvicorn.run("app.main:app", host=host, port=port, reload=True)
