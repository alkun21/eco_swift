from sqlalchemy import create_engine
from sqlalchemy.orm import sessionmaker

from config import settings


# Создаём движок SQLAlchemy для PostgreSQL
engine = create_engine(settings.database_url)

# Фабрика сессий для работы с БД
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)


def get_db():
    """
    Dependency для FastAPI: отдаёт сессию БД и закрывает её после запроса.
    """
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()

