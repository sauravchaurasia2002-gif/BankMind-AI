
from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.schemas.dashboard import DashboardSummary
from app.services.dashboard_service import get_dashboard_summary
from app.core.security import require_roles


router = APIRouter(
    prefix="/dashboard",
    tags=["Dashboard"]
)


# -------------------------------------------------
# DASHBOARD SUMMARY - AUTHENTICATED EMPLOYEES
# -------------------------------------------------

@router.get(
    "/summary",
    response_model=DashboardSummary
)
def dashboard_summary(
    db: Session = Depends(get_db),
    current_user=Depends(
        require_roles(
            "BANK_EMPLOYEE",
            "BANK_MANAGER",
            "SYSTEM_ADMIN"
        )
    )
):

    return get_dashboard_summary(db)
