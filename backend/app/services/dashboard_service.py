
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models import (
    Customer,
    Account,
    Transaction,
    Loan
)


def get_currency_totals(db: Session, currency_column, amount_column):
    """
    Calculate monetary totals separately for each currency.
    """

    results = (
        db.query(
            currency_column.label("currency"),
            func.sum(amount_column).label("amount")
        )
        .group_by(currency_column)
        .order_by(currency_column)
        .all()
    )

    return [
        {
            "currency": row.currency,
            "amount": row.amount or 0
        }
        for row in results
    ]


def get_dashboard_summary(db: Session):
    """
    Fetch banking summary information from MySQL.
    """

    total_customers = (
        db.query(func.count(Customer.customer_id)).scalar() or 0
    )

    total_accounts = (
        db.query(func.count(Account.account_id)).scalar() or 0
    )

    total_transactions = (
        db.query(func.count(Transaction.transaction_id)).scalar() or 0
    )

    total_loans = (
        db.query(func.count(Loan.loan_id)).scalar() or 0
    )

    # Account available balances grouped by currency
    account_balances = get_currency_totals(
        db,
        Account.currency_code,
        Account.available_balance
    )

    # Transaction amounts grouped by currency
    transaction_amounts = get_currency_totals(
        db,
        Transaction.currency_code,
        Transaction.amount
    )

    # Outstanding loan principal grouped by currency
    outstanding_loan_amounts = get_currency_totals(
        db,
        Loan.currency_code,
        Loan.outstanding_principal
    )

    return {
        "total_customers": total_customers,
        "total_accounts": total_accounts,
        "total_transactions": total_transactions,
        "total_loans": total_loans,
        "account_balances": account_balances,
        "transaction_amounts": transaction_amounts,
        "outstanding_loan_amounts": outstanding_loan_amounts
    }
