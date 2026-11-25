
from fastapi import APIRouter, HTTPException
from sqlalchemy import text
from sqlalchemy.exc import SQLAlchemyError

from app.core.config import settings
from app.database.connection import engine


# Create Health Router
router = APIRouter(
    prefix="/health",
    tags=["Health"]
)


# Application Health Check
@router.get("/")
def health_check():

    return {
        "application": settings.APP_NAME,
        "status": "healthy"
    }


# Database Health Check
@router.get("/db")
def database_health_check():

    try:
        with engine.connect() as connection:

            result = connection.execute(text("SELECT 1"))

            result.scalar_one()

        return {
            "database": settings.DB_NAME,
            "status": "connected",
            "message": "MySQL database connection successful"
        }

    except SQLAlchemyError:

        raise HTTPException(
            status_code=503,
            detail={
                "database": settings.DB_NAME,
                "status": "disconnected",
                "message": "Unable to connect to MySQL database"
            }
        )
