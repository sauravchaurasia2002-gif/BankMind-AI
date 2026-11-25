
from langchain_core.tools import tool

from app.services.retrieval_service import search_policy_documents


@tool
def search_banking_policies(question: str) -> str:
    """
    Search BankMind AI's banking policy documents.

    Use this tool for questions about:
    personal loan eligibility, home loan requirements,
    KYC verification, repayment policies, overdue
    management, required documents, and bank procedures.
    """

    results = search_policy_documents(question, k=3)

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
