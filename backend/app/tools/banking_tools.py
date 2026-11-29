
import json
import os
import sys

from fastapi import HTTPException
from langchain_core.tools import tool

from app.database.connection import SessionLocal
from app.services.report_access_service import get_report_access
from app.services.loan_report_service import (
    get_loan_portfolio_summary,
    get_loans_by_type as fetch_loans_by_type,
    get_repayment_summary as fetch_repayment_summary,
    get_overdue_repayments as fetch_overdue_repayments
)


def execute_report(report_function):
    """
    Validate the authenticated MCP user and execute
    a branch-restricted banking report.
    """

    db = SessionLocal()

    try:
        user_id = os.environ.get("BANKMIND_AUTH_USER_ID")

        if not user_id:
            raise PermissionError(
                "Authenticated user context is missing."
            )

        try:
            user_id = int(user_id)
        except (TypeError, ValueError):
            raise PermissionError(
                "Invalid authenticated user context."
            )

        access = get_report_access(
            db=db,
            user_id=user_id
        )

        result = report_function(
            db=db,
            access=access
        )

        return json.dumps(result, default=str)

    except HTTPException as error:
        if error.status_code == 403:
            return json.dumps({
                "error": "authorization_error",
                "message": str(error.detail)
            })

        print(
            f"Banking report HTTP error: {error.status_code}",
            file=sys.stderr
        )

        return json.dumps({
            "error": "report_error",
            "message": "Unable to retrieve the requested banking report."
        })

    except PermissionError as error:
        return json.dumps({
            "error": "authorization_error",
            "message": str(error)
        })

    except Exception as error:
        print(
            f"Banking report tool error: {error}",
            file=sys.stderr
        )

        return json.dumps({
            "error": "report_error",
            "message": "Unable to retrieve the requested banking report."
        })

    finally:
        db.close()


@tool
def get_loan_summary():
    """Retrieve the authorized user's loan portfolio summary."""
    return execute_report(get_loan_portfolio_summary)


@tool
def get_loans_by_type():
    """Retrieve loans grouped by type for the authorized branch."""
    return execute_report(fetch_loans_by_type)


@tool
def get_repayment_summary():
    """Retrieve repayment information for the authorized branch."""
    return execute_report(fetch_repayment_summary)


@tool
def get_overdue_repayments():
    """Retrieve overdue installments for the authorized branch."""
    return execute_report(fetch_overdue_repayments)


BANKING_TOOLS = [
    get_loan_summary,
    get_loans_by_type,
    get_repayment_summary,
    get_overdue_repayments
]
