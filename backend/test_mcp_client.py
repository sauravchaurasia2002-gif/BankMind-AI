
import asyncio

from app.services.mcp_client import get_mcp_tools


async def main():

    print("\nBankMind AI - MCP Client Test")
    print("===================================")

    tools = await get_mcp_tools()

    expected_tools = {
        "loan_portfolio_summary",
        "loans_by_type",
        "repayment_summary",
        "overdue_repayment_details",
        "banking_policy_search"
    }

    discovered_tools = {
        tool.name for tool in tools
    }

    print("\nChecking expected tools...")

    for name in expected_tools:

        if name in discovered_tools:
            print(f"PASS: {name}")
        else:
            print(f"FAIL: {name}")

    if discovered_tools != expected_tools:
        raise RuntimeError(
            "MCP tool discovery did not return the expected tools."
        )

    print("\nMCP CLIENT TEST PASSED!")


if __name__ == "__main__":
    asyncio.run(main())
