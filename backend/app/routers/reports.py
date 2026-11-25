
from datetime import date

from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.schemas.reports import (
    CashFlowReport,
    DebitCreditReport
)
from app.services.report_service import (
    get_cash_flow_report,
    get_debit_credit_report
)
from app.core.security import require_roles


router = APIRouter(
    prefix="/reports",
    tags=["Banking Reports"]
)


# -------------------------------------------------
# CASH FLOW REPORT - AUTHENTICATED EMPLOYEES
# -------------------------------------------------

@router.get(
    "/cash-flow",
    response_model=CashFlowReport
)
def cash_flow_report(
    start_date: date = Query(
        ...,
        description="Report start date (YYYY-MM-DD)"
    ),
    end_date: date = Query(
        ...,
        description="Report end date (YYYY-MM-DD)"
    ),
    db: Session = Depends(get_db),
    current_user=Depends(
        require_roles(
            "BANK_EMPLOYEE",
            "BANK_MANAGER",
            "SYSTEM_ADMIN"
        )
    )
):

    if end_date < start_date:
        raise HTTPException(
            status_code=400,
            detail="End date cannot be earlier than start date"
        )

    return get_cash_flow_report(
        db=db,
        start_date=start_date,
        end_date=end_date
    )


# -------------------------------------------------
# DEBIT & CREDIT REPORT - AUTHENTICATED EMPLOYEES
# -------------------------------------------------

@router.get(
    "/debit-credit",
    response_model=DebitCreditReport
)
def debit_credit_report(
    start_date: date = Query(
        ...,
        description="Report start date (YYYY-MM-DD)"
    ),
    end_date: date = Query(
        ...,
        description="Report end date (YYYY-MM-DD)"
    ),
    status: str | None = Query(
        None,
        description="Optional exact transaction status from the database"
    ),
    db: Session = Depends(get_db),
    current_user=Depends(
        require_roles(
            "BANK_EMPLOYEE",
            "BANK_MANAGER",
            "SYSTEM_ADMIN"
        )
    )
):

    if end_date < start_date:
        raise HTTPException(
            status_code=400,
            detail="End date cannot be earlier than start date"
        )

    status = status.strip() if status else None

    return get_debit_credit_report(
        db=db,
        start_date=start_date,
        end_date=end_date,
        status=status
    )
