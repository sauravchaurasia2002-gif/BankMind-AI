
from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.core.security import get_current_user
from app.services.report_access_service import get_report_access

from app.schemas.loan_reports import (
    LoanPortfolioSummary,
    LoanTypeReport,
    LoanRepaymentSummary,
    OverdueReport
)

from app.services.loan_report_service import (
    get_loan_portfolio_summary,
    get_loans_by_type,
    get_repayment_summary,
    get_overdue_repayments
)


router = APIRouter(
    prefix="/reports/loans",
    tags=["Loan Reports"]
)


def get_access(db: Session, current_user):
    return get_report_access(
        db=db,
        user_id=current_user.user_id
    )


@router.get(
    "/summary",
    response_model=LoanPortfolioSummary
)
def loan_portfolio_summary(
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    access = get_access(db, current_user)

    return get_loan_portfolio_summary(db, access)


@router.get(
    "/by-type",
    response_model=LoanTypeReport
)
def loan_type_report(
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    access = get_access(db, current_user)

    return get_loans_by_type(db, access)


@router.get(
    "/repayments",
    response_model=LoanRepaymentSummary
)
def loan_repayment_report(
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    access = get_access(db, current_user)

    return get_repayment_summary(db, access)


@router.get(
    "/overdue",
    response_model=OverdueReport
)
def overdue_repayment_report(
    db: Session = Depends(get_db),
    current_user=Depends(get_current_user)
):
    access = get_access(db, current_user)

    return get_overdue_repayments(db, access)
