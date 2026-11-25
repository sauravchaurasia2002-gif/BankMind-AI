
from datetime import date, datetime, time, timedelta

from sqlalchemy import func, case
from sqlalchemy.orm import Session

from app.models import Transaction


def get_cash_flow_report(
    db: Session,
    start_date: date,
    end_date: date
):
    """
    Generate a daily cash flow report grouped by date and currency.

    Inflow:
        Transactions having a destination account.

    Outflow:
        Transactions having a source account.

    Net cash flow:
        Total inflow - Total outflow.
    """

    # Convert dates into a datetime range.
    # The end boundary is exclusive, so the complete end date is included.

    start_datetime = datetime.combine(
        start_date,
        time.min
    )

    end_datetime = datetime.combine(
        end_date + timedelta(days=1),
        time.min
    )

    # Calculate daily inflow.
    inflow_expression = func.coalesce(
        func.sum(
            case(
                (
                    Transaction.to_account_id.isnot(None),
                    Transaction.amount
                ),
                else_=0
            )
        ),
        0
    )

    # Calculate daily outflow.
    outflow_expression = func.coalesce(
        func.sum(
            case(
                (
                    Transaction.from_account_id.isnot(None),
                    Transaction.amount
                ),
                else_=0
            )
        ),
        0
    )

    # Group transactions by date and currency.
    results = (
        db.query(
            func.date(
                Transaction.transaction_at
            ).label("report_date"),

            Transaction.currency_code.label("currency"),

            inflow_expression.label("total_inflow"),

            outflow_expression.label("total_outflow"),

            func.count(
                Transaction.transaction_id
            ).label("transaction_count")
        )
        .filter(
            Transaction.transaction_at >= start_datetime,
            Transaction.transaction_at < end_datetime
        )
        .group_by(
            func.date(Transaction.transaction_at),
            Transaction.currency_code
        )
        .order_by(
            func.date(Transaction.transaction_at),
            Transaction.currency_code
        )
        .all()
    )

    daily_reports = []

    for row in results:

        inflow = row.total_inflow or 0
        outflow = row.total_outflow or 0

        daily_reports.append({
            "report_date": row.report_date,
            "currency": row.currency,
            "total_inflow": inflow,
            "total_outflow": outflow,
            "net_cash_flow": inflow - outflow,
            "transaction_count": row.transaction_count
        })

    return {
        "start_date": start_date,
        "end_date": end_date,
        "total_days_with_transactions": len({
    row.report_date for row in results
}),
        "daily_reports": daily_reports
    }


def get_debit_credit_report(
    db: Session,
    start_date: date,
    end_date: date,
    status: str | None = None
):
    """
    Generate date-wise debit and credit reports.

    Debit:
        Transaction has a source account.

    Credit:
        Transaction has a destination account.

    Optional status:
        Filters by the exact transaction_status value
        stored in the database.
    """

    start_datetime = datetime.combine(
        start_date,
        time.min
    )

    end_datetime = datetime.combine(
        end_date + timedelta(days=1),
        time.min
    )

    # Total debit amount
    debit_expression = func.coalesce(
        func.sum(
            case(
                (
                    Transaction.from_account_id.isnot(None),
                    Transaction.amount
                ),
                else_=0
            )
        ),
        0
    )

    # Total credit amount
    credit_expression = func.coalesce(
        func.sum(
            case(
                (
                    Transaction.to_account_id.isnot(None),
                    Transaction.amount
                ),
                else_=0
            )
        ),
        0
    )

    # Count debit transactions
    debit_count_expression = func.sum(
        case(
            (
                Transaction.from_account_id.isnot(None),
                1
            ),
            else_=0
        )
    )

    # Count credit transactions
    credit_count_expression = func.sum(
        case(
            (
                Transaction.to_account_id.isnot(None),
                1
            ),
            else_=0
        )
    )

    query = (
        db.query(
            func.date(
                Transaction.transaction_at
            ).label("report_date"),

            Transaction.currency_code.label("currency"),

            Transaction.transaction_type.label("transaction_type"),

            Transaction.transaction_status.label("transaction_status"),

            debit_expression.label("debit_total"),

            credit_expression.label("credit_total"),

            debit_count_expression.label("debit_count"),

            credit_count_expression.label("credit_count"),

            func.count(
                Transaction.transaction_id
            ).label("transaction_count")
        )
        .filter(
            Transaction.transaction_at >= start_datetime,
            Transaction.transaction_at < end_datetime
        )
    )

    # Apply optional transaction status filter
    if status:
        query = query.filter(
            Transaction.transaction_status == status
        )

    results = (
        query
        .group_by(
            func.date(Transaction.transaction_at),
            Transaction.currency_code,
            Transaction.transaction_type,
            Transaction.transaction_status
        )
        .order_by(
            func.date(Transaction.transaction_at),
            Transaction.currency_code,
            Transaction.transaction_type,
            Transaction.transaction_status
        )
        .all()
    )

    daily_reports = []

    for row in results:

        daily_reports.append({
            "report_date": row.report_date,
            "currency": row.currency,
            "transaction_type": row.transaction_type,
            "transaction_status": row.transaction_status,
            "debit_total": row.debit_total or 0,
            "credit_total": row.credit_total or 0,
            "debit_count": row.debit_count or 0,
            "credit_count": row.credit_count or 0,
            "transaction_count": row.transaction_count
        })

    return {
        "start_date": start_date,
        "end_date": end_date,
        "status_filter": status,
        "total_days_with_transactions": len({
            row.report_date for row in results
        }),
        "daily_reports": daily_reports
    }

