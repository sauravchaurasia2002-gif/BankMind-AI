
import os

from langchain_core.tools import tool

from app.database.connection import SessionLocal
from app.services.report_access_service import get_report_access
from app.services.retrieval_service import search_policy_documents


def validate_authenticated_user():
    """
    Validate the MCP subprocess user against MySQL.
    """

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

    db = SessionLocal()

    try:
        return get_report_access(
            db=db,
            user_id=user_id
        )
    finally:
        db.close()


@tool
def search_banking_policies(question: str) -> str:
    """
    Search BankMind AI's banking policy documents.

    Requires an authenticated and active banking user.

    Use this tool for questions about:
    personal loan eligibility, home loan requirements,
    KYC verification, repayment policies, overdue
    management, required documents, and bank procedures.
    """

    try:
        validate_authenticated_user()

        results = search_policy_documents(
            question,
            k=3
        )

        if not results:
            return "No relevant banking policy information was found."

        response = []

        for index, result in enumerate(results, start=1):

            response.append(
                f"""
Policy Result {index}

Source: {result['source']}
Page: {result['page']}

Content:
{result['content']}
"""
            )

        return "\n".join(response)

    except Exception as error:
        print(f"Banking policy search error: {error}")

        return (
            "Unable to retrieve banking policy information "
            "for this request."
        )
