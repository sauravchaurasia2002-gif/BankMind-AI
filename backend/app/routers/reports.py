
from datetime import date

from fastapi import APIRouter, Depends, HTTPException, Query
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.core.security import get_current_user

from app.schemas.reports import (
    CashFlowReport,
    DebitCreditReport
)

from app.services.report_service import (
    get_cash_flow_report,
    get_debit_credit_report
)

from app.services.report_access_service import get_report_access


router = APIRouter(
    prefix="/reports",
    tags=["Banking Reports"]
)


@router.get(
    "/cash-flow",
    response_model=CashFlowReport
)
def cash_flow_report(
    start_date: date = Query(...),
    end_date: date = Query(...),
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    if end_date < start_date:
        raise HTTPException(
            status_code=400,
            detail="End date cannot be earlier than start date"
        )

    access = get_report_access(
        db=db,
        user_id=current_user.user_id
    )

    return get_cash_flow_report(
        db=db,
        start_date=start_date,
        end_date=end_date,
        access=access
    )


@router.get(
    "/debit-credit",
    response_model=DebitCreditReport
)
def debit_credit_report(
    start_date: date = Query(...),
    end_date: date = Query(...),
    status: str | None = Query(None),
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    if end_date < start_date:
        raise HTTPException(
            status_code=400,
            detail="End date cannot be earlier than start date"
        )

    access = get_report_access(
        db=db,
        user_id=current_user.user_id
    )

    status = status.strip() if status else None

    return get_debit_credit_report(
        db=db,
        start_date=start_date,
        end_date=end_date,
        status=status,
        access=access
    )
