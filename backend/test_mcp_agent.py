
import asyncio
import os

from langchain_core.messages import HumanMessage
from app.agents.mcp_banking_agent import build_mcp_banking_agent


async def run_agent(agent, question, conversation_id):

    print("\nQuestion:", question)
    print("-----------------------------------")

    initial_state = {
        "question": question,
        "messages": [HumanMessage(content=question)]
    }

    config = {
        "configurable": {
            "thread_id": conversation_id
        }
    }

    result = await agent.ainvoke(initial_state, config=config)

    print("\nBankMind AI Answer:")
    print(result.get("answer", "No answer returned."))

    print("\n-----------------------------------")


async def main():

    print("\nBankMind AI - Async MCP Agent Test")
    print("===================================")

    user_id = os.getenv("BANKMIND_TEST_USER_ID")

    if not user_id or not user_id.isdigit():
        raise ValueError(
            "Set BANKMIND_TEST_USER_ID to an active banking user's database ID."
        )

    agent = await build_mcp_banking_agent(
        authenticated_user_id=int(user_id)
    )

    await run_agent(
        agent,
        "How many active loans are there?",
        "mcp_agent_test_001"
    )

    await run_agent(
        agent,
        "What is the minimum monthly income required for a personal loan?",
        "mcp_agent_test_002"
    )

    print("\nASYNC MCP AGENT TEST COMPLETED!")


if __name__ == "__main__":
    asyncio.run(main())
