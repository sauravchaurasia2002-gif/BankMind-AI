
from datetime import date
from decimal import Decimal

from pydantic import BaseModel


class CurrencyAmount(BaseModel):
    currency: str
    amount: Decimal


class CurrencyLoanSummary(BaseModel):
    currency: str
    total_principal: Decimal
    outstanding_principal: Decimal


class LoanStatusSummary(BaseModel):
    loan_status: str
    currency: str
    total_loans: int
    total_principal: Decimal
    outstanding_principal: Decimal


class LoanTypeSummary(BaseModel):
    loan_type: str
    currency: str
    total_loans: int
    total_principal: Decimal
    outstanding_principal: Decimal


class LoanPortfolioSummary(BaseModel):
    total_loans: int
    total_principal_by_currency: list[CurrencyLoanSummary]
    loans_by_status: list[LoanStatusSummary]


class LoanTypeReport(BaseModel):
    total_loan_types: int
    loans_by_type: list[LoanTypeSummary]


class RepaymentStatusSummary(BaseModel):
    payment_status: str
    currency: str
    total_repayments: int
    principal_amount: Decimal
    interest_amount: Decimal
    total_amount: Decimal
    paid_amount: Decimal


class LoanRepaymentSummary(BaseModel):
    total_repayments: int
    repayments_by_status: list[RepaymentStatusSummary]


class OverdueRepayment(BaseModel):
    repayment_id: int
    loan_id: int
    installment_number: int
    due_date: date
    currency: str
    total_amount: Decimal
    paid_amount: Decimal
    remaining_amount: Decimal
    payment_status: str


class OverdueReport(BaseModel):
    total_overdue_installments: int
    total_overdue_amount_by_currency: list[CurrencyAmount]
    overdue_installments: list[OverdueRepayment]
