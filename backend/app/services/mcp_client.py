
import os
import sys
from pathlib import Path

from langchain_mcp_adapters.client import MultiServerMCPClient


BACKEND_DIR = Path(__file__).resolve().parents[2]


def create_mcp_client(authenticated_user_id: int):

    if not authenticated_user_id:
        raise ValueError("Authenticated user ID is required.")

    server_env = os.environ.copy()

    # Allow the MCP subprocess to import backend modules.
    server_env["PYTHONPATH"] = str(BACKEND_DIR)

    # Trusted identity supplied by FastAPI, never by the LLM.
    server_env["BANKMIND_AUTH_USER_ID"] = str(
        int(authenticated_user_id)
    )

    client = MultiServerMCPClient(
        {
            "bankmind": {
                "transport": "stdio",
                "command": sys.executable,
                "args": [
                    "-m",
                    "app.mcp_server.server"
                ],
                "env": server_env
            }
        }
    )

    return client


async def get_mcp_tools(authenticated_user_id: int):

    client = create_mcp_client(authenticated_user_id)

    tools = await client.get_tools()

    print("\nBankMind AI - MCP Client")
    print("-----------------------------------")
    print("MCP connection configured successfully!")
    print("\nDiscovered MCP Tools:")

    for tool in tools:
        print("-", tool.name)

    print("\nTotal MCP tools discovered:", len(tools))

    return tools
