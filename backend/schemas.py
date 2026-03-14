from pydantic import BaseModel, EmailStr
from typing import Optional, Literal


class UserRegister(BaseModel):
    nickname: str
    email: EmailStr
    phone: Optional[str] = None
    password: str


class UserLogin(BaseModel):
    nickname: str  # можно заменить на email, если нужно
    password: str


class TokenResponse(BaseModel):
    access_token: str
    token_type: str = "bearer"
    nickname: str


class BottlePathRequest(BaseModel):
    """
    Данные, которые присылает приложение после опроса пользователя
    (сценарий «путь бутылки» / бумага / органика).
    """

    # общий сценарий: пластик / бумага / органика
    scenario: Literal["plastic", "paper", "organic"]

    # Шаг 1 — что за предмет
    item_type: Optional[str] = None  # "бутылка", "контейнер", "пакет" и т.п.

    # Шаг 2 — маркировка пластика
    plastic_code: Optional[int] = None  # 1..7
    no_code: bool = False  # нажали «Не вижу цифру»

    # Шаг 3 — описание пластика, если не видно цифру
    plastic_texture: Optional[str] = None  # "прозрачный", "шуршащий пакет" и т.п.

    # Шаг 4 — чистота предмета
    cleanliness: Optional[str] = None  # "чисто", "есть остатки", "помою"

    # Шаг 5 — крышки/этикетки и доп. детали
    caps_status: Optional[str] = None

    # Бумага
    paper_type: Optional[str] = None  # коробка, газета, стаканчик и т.д.
    paper_clean: Optional[bool] = None
    paper_has_plastic: Optional[bool] = None

    # Органика
    organic_type: Optional[str] = None  # овощи, мясо и т.п.
    organic_pure: Optional[bool] = None  # только органика без упаковки
    compost_option: Optional[str] = None  # "компост", "диспоузер", "мусорка"


class BottlePathAdvice(BaseModel):
    """Ответ ИИ: статус + текст рекомендации."""

    status: str  # "OK", "HARD", "NO"
    title: str
    advice: str

