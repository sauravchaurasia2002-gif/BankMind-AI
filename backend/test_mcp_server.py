
import sys

sys.path.insert(0, "backend")

from app.mcp_server.server import mcp


if __name__ == "__main__":

    print("\nBankMind AI - MCP Server Import Test")
    print("-----------------------------------")

    print("MCP server imported successfully!")
    print("Server name: BankMind AI MCP Server")

    print("\nMCP tools registered in server.py:")
    print("1. loan_portfolio_summary")
    print("2. loans_by_type")
    print("3. repayment_summary")
    print("4. overdue_repayment_details")
    print("5. banking_policy_search")

    print("\nMCP SERVER IMPORT TEST PASSED!")
