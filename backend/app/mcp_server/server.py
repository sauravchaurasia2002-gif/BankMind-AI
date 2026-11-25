
from mcp.server.fastmcp import FastMCP

from app.tools.banking_tools import (
    get_loan_summary,
    get_loans_by_type,
    get_repayment_summary,
    get_overdue_repayments
)

from app.tools.rag_tools import search_banking_policies


# -------------------------------------------------
# INITIALIZE MCP SERVER
# -------------------------------------------------

mcp = FastMCP("BankMind AI MCP Server")


# -------------------------------------------------
# BANKING REPORT TOOLS
# -------------------------------------------------

@mcp.tool()
def loan_portfolio_summary() -> str:
    """
    Retrieve the overall banking loan portfolio summary.

    Returns total loans, principal amounts,
    outstanding amounts and loan statuses.
    """
    return get_loan_summary.invoke({})


@mcp.tool()
def loans_by_type() -> str:
    """
    Retrieve loans grouped by type.

    Includes personal, home, car, education
    and business loans.
    """
    return get_loans_by_type.invoke({})


@mcp.tool()
def repayment_summary() -> str:
    """
    Retrieve loan repayment information.

    Includes paid, pending, overdue,
    partial and failed repayments.
    """
    return get_repayment_summary.invoke({})


@mcp.tool()
def overdue_repayment_details() -> str:
    """
    Retrieve overdue loan installment details
    and outstanding overdue amounts.
    """
    return get_overdue_repayments.invoke({})


# -------------------------------------------------
# RAG POLICY SEARCH TOOL
# -------------------------------------------------

@mcp.tool()
def banking_policy_search(question: str) -> str:
    """
    Search banking policy documents using
    semantic retrieval from ChromaDB.

    Useful for personal loans, home loans,
    KYC, required documents and repayment policies.
    """
    return search_banking_policies.invoke({
        "question": question
    })


# -------------------------------------------------
# START MCP SERVER
# -------------------------------------------------

if __name__ == "__main__":
    mcp.run(transport="stdio")
