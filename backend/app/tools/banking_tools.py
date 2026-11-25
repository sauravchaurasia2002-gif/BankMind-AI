
import json
import requests

from langchain_core.tools import tool


API_BASE_URL = "http://127.0.0.1:8000"


def call_banking_api(endpoint: str):
    """
    Reusable function to communicate with
    the existing BankMind AI FastAPI backend.
    """

    try:
        response = requests.get(
            f"{API_BASE_URL}{endpoint}",
            timeout=20
        )

        response.raise_for_status()

        return response.json()

    except requests.exceptions.RequestException as error:
        return {
            "error": f"Banking API request failed: {str(error)}"
        }


@tool
def get_loan_summary():
    """
    Retrieve the overall loan portfolio summary,
    including total loans, principal amounts,
    outstanding amounts and loan statuses.
    """

    result = call_banking_api("/reports/loans/summary")

    return json.dumps(result, default=str)


@tool
def get_loans_by_type():
    """
    Retrieve loan information grouped by loan type,
    including personal, home, car, education
    and business loans.
    """

    result = call_banking_api("/reports/loans/by-type")

    return json.dumps(result, default=str)


@tool
def get_repayment_summary():
    """
    Retrieve loan repayment information grouped
    by payment status, including paid, pending,
    overdue, partial and failed repayments.
    """

    result = call_banking_api("/reports/loans/repayments")

    return json.dumps(result, default=str)


@tool
def get_overdue_repayments():
    """
    Retrieve overdue loan installment information,
    including overdue amounts and installment details.
    """

    result = call_banking_api("/reports/loans/overdue")

    return json.dumps(result, default=str)


# Collection of tools available to the banking agent
BANKING_TOOLS = [
    get_loan_summary,
    get_loans_by_type,
    get_repayment_summary,
    get_overdue_repayments
]
