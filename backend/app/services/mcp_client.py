
import os
import sys
from pathlib import Path

from langchain_mcp_adapters.client import MultiServerMCPClient


# -------------------------------------------------
# MCP SERVER CONFIGURATION
# -------------------------------------------------

BACKEND_DIR = Path(__file__).resolve().parents[2]


def create_mcp_client():

    server_env = os.environ.copy()

    # Allow the MCP subprocess to import backend modules.
    server_env["PYTHONPATH"] = str(BACKEND_DIR)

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


# -------------------------------------------------
# DISCOVER MCP TOOLS
# -------------------------------------------------

async def get_mcp_tools():

    client = create_mcp_client()

    tools = await client.get_tools()

    print("\nBankMind AI - MCP Client")
    print("-----------------------------------")

    print("MCP connection configured successfully!")

    print("\nDiscovered MCP Tools:")

    for tool in tools:
        print("-", tool.name)

    print("\nTotal MCP tools discovered:", len(tools))

    return tools
