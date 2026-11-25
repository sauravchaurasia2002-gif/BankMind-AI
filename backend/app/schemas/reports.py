
from datetime import date
from decimal import Decimal

from pydantic import BaseModel


class DailyCashFlow(BaseModel):
    report_date: date
    currency: str

    total_inflow: Decimal
    total_outflow: Decimal
    net_cash_flow: Decimal

    transaction_count: int


class CashFlowReport(BaseModel):
    start_date: date
    end_date: date

    total_days_with_transactions: int
    daily_reports: list[DailyCashFlow]


from decimal import Decimal


class DailyDebitCredit(BaseModel):
    report_date: date
    currency: str
    transaction_type: str
    transaction_status: str

    debit_total: Decimal
    credit_total: Decimal

    debit_count: int
    credit_count: int
    transaction_count: int


class DebitCreditReport(BaseModel):
    start_date: date
    end_date: date
    status_filter: str | None

    total_days_with_transactions: int
    daily_reports: list[DailyDebitCredit]
