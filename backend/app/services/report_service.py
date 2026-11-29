
from datetime import date, datetime, time, timedelta

from sqlalchemy import func, case, or_
from sqlalchemy.orm import Session, aliased

from app.models import Transaction, Account


def apply_transaction_branch_scope(query, access, source, destination):
    """
    Restrict transaction records to the authenticated user's branch.

    A branch can see its own debit or credit side of a transaction.
    """

    if not access:
        raise PermissionError("Report access context is required.")

    if (
        access.get("role") == "SYSTEM_ADMIN"
        and access.get("all_branches") is True
    ):
        return query

    branch_id = access.get("branch_id")

    if branch_id is None or access.get("all_branches") is True:
        raise PermissionError("Invalid branch access permissions.")

    return query.filter(
        or_(
            source.branch_id == branch_id,
            destination.branch_id == branch_id
        )
    )


def get_cash_flow_report(
    db: Session,
    start_date: date,
    end_date: date,
    access: dict
):
    """
    Generate a daily cash flow report grouped by date and currency.
    """

    start_datetime = datetime.combine(start_date, time.min)
    end_datetime = datetime.combine(
        end_date + timedelta(days=1),
        time.min
    )

    source = aliased(Account)
    destination = aliased(Account)

    inflow_condition = (
        Transaction.to_account_id.isnot(None)
    )

    outflow_condition = (
        Transaction.from_account_id.isnot(None)
    )

    if access.get("role") != "SYSTEM_ADMIN":
        branch_id = access.get("branch_id")

        if branch_id is None or access.get("all_branches") is True:
            raise PermissionError("Invalid branch access permissions.")

        inflow_condition = (
            Transaction.to_account_id.isnot(None)
            & (destination.branch_id == branch_id)
        )

        outflow_condition = (
            Transaction.from_account_id.isnot(None)
            & (source.branch_id == branch_id)
        )

    inflow_expression = func.coalesce(
        func.sum(
            case(
                (inflow_condition, Transaction.amount),
                else_=0
            )
        ),
        0
    )

    outflow_expression = func.coalesce(
        func.sum(
            case(
                (outflow_condition, Transaction.amount),
                else_=0
            )
        ),
        0
    )

    query = db.query(
        func.date(Transaction.transaction_at).label("report_date"),
        Transaction.currency_code.label("currency"),
        inflow_expression.label("total_inflow"),
        outflow_expression.label("total_outflow"),
        func.count(Transaction.transaction_id).label(
            "transaction_count"
        )
    ).outerjoin(
        source,
        Transaction.from_account_id == source.account_id
    ).outerjoin(
        destination,
        Transaction.to_account_id == destination.account_id
    ).filter(
        Transaction.transaction_at >= start_datetime,
        Transaction.transaction_at < end_datetime
    )

    query = apply_transaction_branch_scope(
        query,
        access,
        source,
        destination
    )

    results = query.group_by(
        func.date(Transaction.transaction_at),
        Transaction.currency_code
    ).order_by(
        func.date(Transaction.transaction_at),
        Transaction.currency_code
    ).all()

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
    access: dict,
    status: str | None = None
):
    """
    Generate date-wise debit and credit reports
    restricted to the authenticated user's branch.
    """

    start_datetime = datetime.combine(start_date, time.min)
    end_datetime = datetime.combine(
        end_date + timedelta(days=1),
        time.min
    )

    source = aliased(Account)
    destination = aliased(Account)

    debit_condition = Transaction.from_account_id.isnot(None)
    credit_condition = Transaction.to_account_id.isnot(None)

    if access.get("role") != "SYSTEM_ADMIN":
        branch_id = access.get("branch_id")

        if branch_id is None or access.get("all_branches") is True:
            raise PermissionError("Invalid branch access permissions.")

        debit_condition = (
            Transaction.from_account_id.isnot(None)
            & (source.branch_id == branch_id)
        )

        credit_condition = (
            Transaction.to_account_id.isnot(None)
            & (destination.branch_id == branch_id)
        )

    debit_expression = func.coalesce(
        func.sum(
            case(
                (debit_condition, Transaction.amount),
                else_=0
            )
        ),
        0
    )

    credit_expression = func.coalesce(
        func.sum(
            case(
                (credit_condition, Transaction.amount),
                else_=0
            )
        ),
        0
    )

    debit_count_expression = func.sum(
        case((debit_condition, 1), else_=0)
    )

    credit_count_expression = func.sum(
        case((credit_condition, 1), else_=0)
    )

    query = db.query(
        func.date(Transaction.transaction_at).label("report_date"),
        Transaction.currency_code.label("currency"),
        Transaction.transaction_type.label("transaction_type"),
        Transaction.transaction_status.label("transaction_status"),
        debit_expression.label("debit_total"),
        credit_expression.label("credit_total"),
        debit_count_expression.label("debit_count"),
        credit_count_expression.label("credit_count"),
        func.count(Transaction.transaction_id).label(
            "transaction_count"
        )
    ).outerjoin(
        source,
        Transaction.from_account_id == source.account_id
    ).outerjoin(
        destination,
        Transaction.to_account_id == destination.account_id
    ).filter(
        Transaction.transaction_at >= start_datetime,
        Transaction.transaction_at < end_datetime
    )

    query = apply_transaction_branch_scope(
        query,
        access,
        source,
        destination
    )

    if status:
        query = query.filter(
            Transaction.transaction_status == status
        )

    results = query.group_by(
        func.date(Transaction.transaction_at),
        Transaction.currency_code,
        Transaction.transaction_type,
        Transaction.transaction_status
    ).order_by(
        func.date(Transaction.transaction_at),
        Transaction.currency_code,
        Transaction.transaction_type,
        Transaction.transaction_status
    ).all()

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
