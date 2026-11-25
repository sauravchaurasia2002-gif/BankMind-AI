
from fastapi import APIRouter, Depends
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.core.security import require_roles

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


# Common access control for authorized employees
authorized_employee = require_roles(
    "BANK_EMPLOYEE",
    "BANK_MANAGER",
    "SYSTEM_ADMIN"
)


# 1. Overall loan portfolio summary
@router.get(
    "/summary",
    response_model=LoanPortfolioSummary
)
def loan_portfolio_summary(
    db: Session = Depends(get_db),
    current_user=Depends(authorized_employee)
):
    return get_loan_portfolio_summary(db)


# 2. Loan distribution by type
@router.get(
    "/by-type",
    response_model=LoanTypeReport
)
def loan_type_report(
    db: Session = Depends(get_db),
    current_user=Depends(authorized_employee)
):
    return get_loans_by_type(db)


# 3. Loan repayment summary
@router.get(
    "/repayments",
    response_model=LoanRepaymentSummary
)
def loan_repayment_report(
    db: Session = Depends(get_db),
    current_user=Depends(authorized_employee)
):
    return get_repayment_summary(db)


# 4. Overdue installment report
@router.get(
    "/overdue",
    response_model=OverdueReport
)
def overdue_repayment_report(
    db: Session = Depends(get_db),
    current_user=Depends(authorized_employee)
):
    return get_overdue_repayments(db)
