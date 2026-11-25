
from sqlalchemy import func
from sqlalchemy.orm import Session

from app.models import Loan, LoanRepayment


def get_loan_portfolio_summary(db: Session):

    # Total number of loan records
    total_loans = (
        db.query(func.count(Loan.loan_id)).scalar() or 0
    )

    # Principal and outstanding balance grouped by currency
    currency_results = (
        db.query(
            Loan.currency_code.label("currency"),
            func.sum(Loan.principal_amount).label("total_principal"),
            func.sum(Loan.outstanding_principal).label(
                "outstanding_principal"
            )
        )
        .group_by(Loan.currency_code)
        .order_by(Loan.currency_code)
        .all()
    )

    total_principal_by_currency = [
        {
            "currency": row.currency,
            "total_principal": row.total_principal or 0,
            "outstanding_principal": row.outstanding_principal or 0
        }
        for row in currency_results
    ]

    # Loan distribution by status and currency
    status_results = (
        db.query(
            Loan.loan_status.label("loan_status"),
            Loan.currency_code.label("currency"),
            func.count(Loan.loan_id).label("total_loans"),
            func.sum(Loan.principal_amount).label("total_principal"),
            func.sum(Loan.outstanding_principal).label(
                "outstanding_principal"
            )
        )
        .group_by(
            Loan.loan_status,
            Loan.currency_code
        )
        .order_by(
            Loan.loan_status,
            Loan.currency_code
        )
        .all()
    )

    loans_by_status = [
        {
            "loan_status": row.loan_status,
            "currency": row.currency,
            "total_loans": row.total_loans,
            "total_principal": row.total_principal or 0,
            "outstanding_principal": row.outstanding_principal or 0
        }
        for row in status_results
    ]

    return {
        "total_loans": total_loans,
        "total_principal_by_currency": total_principal_by_currency,
        "loans_by_status": loans_by_status
    }


def get_loans_by_type(db: Session):

    results = (
        db.query(
            Loan.loan_type.label("loan_type"),
            Loan.currency_code.label("currency"),
            func.count(Loan.loan_id).label("total_loans"),
            func.sum(Loan.principal_amount).label("total_principal"),
            func.sum(Loan.outstanding_principal).label(
                "outstanding_principal"
            )
        )
        .group_by(
            Loan.loan_type,
            Loan.currency_code
        )
        .order_by(
            Loan.loan_type,
            Loan.currency_code
        )
        .all()
    )

    loans_by_type = [
        {
            "loan_type": row.loan_type,
            "currency": row.currency,
            "total_loans": row.total_loans,
            "total_principal": row.total_principal or 0,
            "outstanding_principal": row.outstanding_principal or 0
        }
        for row in results
    ]

    return {
        "total_loan_types": len({
            row.loan_type for row in results
        }),
        "loans_by_type": loans_by_type
    }


def get_repayment_summary(db: Session):

    results = (
        db.query(
            LoanRepayment.payment_status.label("payment_status"),
            Loan.currency_code.label("currency"),

            func.count(
                LoanRepayment.repayment_id
            ).label("total_repayments"),

            func.sum(
                LoanRepayment.principal_amount
            ).label("principal_amount"),

            func.sum(
                LoanRepayment.interest_amount
            ).label("interest_amount"),

            func.sum(
                LoanRepayment.total_amount
            ).label("total_amount"),

            func.sum(
                LoanRepayment.paid_amount
            ).label("paid_amount")
        )
        .join(
            Loan,
            Loan.loan_id == LoanRepayment.loan_id
        )
        .group_by(
            LoanRepayment.payment_status,
            Loan.currency_code
        )
        .order_by(
            LoanRepayment.payment_status,
            Loan.currency_code
        )
        .all()
    )

    repayments_by_status = [
        {
            "payment_status": row.payment_status,
            "currency": row.currency,
            "total_repayments": row.total_repayments,
            "principal_amount": row.principal_amount or 0,
            "interest_amount": row.interest_amount or 0,
            "total_amount": row.total_amount or 0,
            "paid_amount": row.paid_amount or 0
        }
        for row in results
    ]

    total_repayments = sum(
        row.total_repayments for row in results
    )

    return {
        "total_repayments": total_repayments,
        "repayments_by_status": repayments_by_status
    }


def get_overdue_repayments(db: Session):

    # Retrieve installments marked OVERDUE in the database.
    results = (
        db.query(
            LoanRepayment.repayment_id,
            LoanRepayment.loan_id,
            LoanRepayment.installment_number,
            LoanRepayment.due_date,
            Loan.currency_code.label("currency"),
            LoanRepayment.total_amount,
            LoanRepayment.paid_amount,
            LoanRepayment.payment_status
        )
        .join(
            Loan,
            Loan.loan_id == LoanRepayment.loan_id
        )
        .filter(
            LoanRepayment.payment_status == "OVERDUE"
        )
        .order_by(
            LoanRepayment.due_date
        )
        .all()
    )

    overdue_installments = [
        {
            "repayment_id": row.repayment_id,
            "loan_id": row.loan_id,
            "installment_number": row.installment_number,
            "due_date": row.due_date,
            "currency": row.currency,
            "total_amount": row.total_amount,
            "paid_amount": row.paid_amount,
            "remaining_amount": max(
                row.total_amount - row.paid_amount,
                0
            ),
            "payment_status": row.payment_status
        }
        for row in results
    ]

    # Group overdue remaining amounts by currency
    overdue_totals = (
        db.query(
            Loan.currency_code.label("currency"),
            func.sum(
                func.greatest(
                    LoanRepayment.total_amount
                    - LoanRepayment.paid_amount,
                    0
                )
            ).label("outstanding_principal")
        )
        .join(
            Loan,
            Loan.loan_id == LoanRepayment.loan_id
        )
        .filter(
            LoanRepayment.payment_status == "OVERDUE"
        )
        .group_by(Loan.currency_code)
        .order_by(Loan.currency_code)
        .all()
    )

    total_overdue_amount_by_currency = [
        {
            "currency": row.currency,
            "amount": row.outstanding_principal or 0
        }
        for row in overdue_totals
    ]

    return {
        "total_overdue_installments": len(results),
        "total_overdue_amount_by_currency": (
            total_overdue_amount_by_currency
        ),
        "overdue_installments": overdue_installments
    }
