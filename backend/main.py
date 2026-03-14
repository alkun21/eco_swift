from fastapi import APIRouter, Depends, FastAPI, HTTPException
from fastapi.middleware.cors import CORSMiddleware
from sqlalchemy.orm import Session

from auth import create_access_token, hash_password, verify_password
from database import engine, get_db
from models import Base, User
from schemas import (
    BottlePathAdvice,
    BottlePathRequest,
    TokenResponse,
    UserLogin,
    UserRegister,
)
from ai_helper import get_bottle_path_advice

# Создаём таблицы в БД (если их ещё нет)
Base.metadata.create_all(bind=engine)

app = FastAPI(title="Ecology Backend")

# CORS, чтобы iOS-приложение могло обращаться к API
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # в продакшене лучше указать конкретный домен
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)


@app.post("/api/register", response_model=TokenResponse)
def register(body: UserRegister, db: Session = Depends(get_db)):
    # Проверяем, что ник и email свободны
    if db.query(User).filter(User.nickname == body.nickname).first():
        raise HTTPException(status_code=400, detail="Nickname already taken")
    if db.query(User).filter(User.email == body.email).first():
        raise HTTPException(status_code=400, detail="Email already taken")

    user = User(
        nickname=body.nickname,
        email=body.email,
        phone=body.phone,
        password_hash=hash_password(body.password),
    )
    db.add(user)
    db.commit()
    db.refresh(user)

    token = create_access_token({"sub": str(user.id), "nickname": user.nickname})
    return TokenResponse(access_token=token, nickname=user.nickname)


@app.post("/api/login", response_model=TokenResponse)
def login(body: UserLogin, db: Session = Depends(get_db)):
    user = db.query(User).filter(User.nickname == body.nickname).first()
    if not user or not verify_password(body.password, user.password_hash):
        raise HTTPException(status_code=401, detail="Invalid nickname or password")

    token = create_access_token({"sub": str(user.id), "nickname": user.nickname})
    return TokenResponse(access_token=token, nickname=user.nickname)


@app.post("/api/recycle-advice", response_model=BottlePathAdvice)
def recycle_advice(body: BottlePathRequest) -> BottlePathAdvice:
    """Маршрут для ИИ-помощника по сортировке."""
    return get_bottle_path_advice(body)


@app.get("/health")
def health():
    return {"status": "ok"}

