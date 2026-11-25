
from decimal import Decimal

from pydantic import BaseModel


class CurrencyTotal(BaseModel):
    currency: str
    amount: Decimal


class DashboardSummary(BaseModel):
    total_customers: int
    total_accounts: int
    total_transactions: int
    total_loans: int

    account_balances: list[CurrencyTotal]
    transaction_amounts: list[CurrencyTotal]
    outstanding_loan_amounts: list[CurrencyTotal]
