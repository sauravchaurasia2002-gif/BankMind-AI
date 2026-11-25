
import asyncio
import os
import sys
from pathlib import Path

from mcp import ClientSession, StdioServerParameters
from mcp.client.stdio import stdio_client


BACKEND_DIR = Path(__file__).resolve().parent

server_env = os.environ.copy()
server_env["PYTHONPATH"] = str(BACKEND_DIR)

server_params = StdioServerParameters(
    command=sys.executable,
    args=["-m", "app.mcp_server.server"],
    env=server_env
)


async def main():

    print("\nBankMind AI - MCP Banking Tools Test")
    print("-----------------------------------")

    async with stdio_client(server_params) as (read, write):

        async with ClientSession(read, write) as session:

            await session.initialize()

            print("\nMCP connection established!")

            tools_response = await session.list_tools()

            print("\nAvailable MCP Tools:")

            for tool in tools_response.tools:
                print("-", tool.name)

            print("\nTesting banking report tools...")

            test_cases = [
                "loan_portfolio_summary",
                "loans_by_type",
                "repayment_summary",
                "overdue_repayment_details"
            ]

            for tool_name in test_cases:

                print("\n===================================")
                print("Testing:", tool_name)
                print("===================================")

                result = await session.call_tool(
                    tool_name,
                    arguments={}
                )

                if result.isError:
                    raise RuntimeError(
                        f"MCP tool failed: {tool_name}"
                    )

                for content in result.content:
                    if content.type == "text":
                        print(content.text[:2000])

                print("\nTool execution successful!")

            print("\nALL MCP BANKING TOOL TESTS PASSED!")


if __name__ == "__main__":
    asyncio.run(main())
