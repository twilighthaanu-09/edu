"""
app/services/cache.py
Redis wrapper for caching JSON and managing per-user quotas.
"""
import os
import json
import redis
from typing import Optional

REDIS_URL = os.getenv("REDIS_URL", "redis://localhost:6379/0")
CACHE_LESSON_TTL = int(os.getenv("CACHE_LESSON_TTL", "2592000"))
CACHE_QUIZ_TTL = int(os.getenv("CACHE_QUIZ_TTL", "604800"))
FREE_TIER_DAILY_CALLS = int(os.getenv("FREE_TIER_DAILY_CALLS", "100"))

redis_client = redis.from_url(REDIS_URL, decode_responses=True)

def cache_get(key: str) -> Optional[dict]:
    val = redis_client.get(key)
    if not val:
        return None
    try:
        return json.loads(val)
    except Exception:
        return None

def cache_set(key: str, value: dict, ttl: int = CACHE_LESSON_TTL) -> None:
    redis_client.set(key, json.dumps(value), ex=ttl)

def quota_increment_and_check(user_id: str) -> bool:
    """
    Increment user's daily counter and return True if still within free tier; False if exceeded.
    Uses key: quota:{user_id}:{YYYYMMDD}
    """
    from datetime import datetime
    day = datetime.utcnow().strftime("%Y%m%d")
    k = f"quota:{user_id}:{day}"
    cur = redis_client.incr(k)
    if cur == 1:
        redis_client.expire(k, 60*60*24)  # expire after a day
    return cur <= FREE_TIER_DAILY_CALLS
