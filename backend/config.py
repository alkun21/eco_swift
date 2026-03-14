from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    """
    Глобальные настройки backend-приложения.
    Значения можно переопределять через переменные окружения или .env.
    """

    # строка подключения к вашей БД PostgreSQL
    database_url: str = (
        "postgresql://ecology_user:21032007@localhost:5432/ecology_db"
    )

    # настройки JWT
    jwt_secret: str = "change-this-secret-in-production"
    jwt_algorithm: str = "HS256"
    access_token_expire_minutes: int = 60 * 24 * 7  # 7 дней

    # ключ для Gemini / Google AI (лежит в backend/.env, в git не попадает)
    ai_api_key: str

    class Config:
        env_file = ".env"


settings = Settings()

