
import asyncio

from langchain_core.messages import HumanMessage

from app.agents.mcp_banking_agent import build_mcp_banking_agent


async def test_agent(agent, question, conversation_id):

    print("\nQuestion:", question)
    print("-----------------------------------")

    initial_state = {
        "question": question,
        "messages": [
            HumanMessage(content=question)
        ]
    }

    config = {
        "configurable": {
            "thread_id": conversation_id
        }
    }

    # Execute LangGraph asynchronously
    result = await agent.ainvoke(
        initial_state,
        config=config
    )

    print("\nBankMind AI Answer:")
    print(result.get("answer", ""))

    print("\n-----------------------------------")


async def main():

    print("\nBankMind AI - Async MCP Agent Test")
    print("===================================")

    # Build agent asynchronously
    agent = await build_mcp_banking_agent()

    # Test 1: MySQL banking question
    await test_agent(
        agent,
        "How many active loans are there?",
        "mcp_agent_test_001"
    )

    # Test 2: RAG policy question
    await test_agent(
        agent,
        "What is the minimum monthly income required for a personal loan?",
        "mcp_agent_test_002"
    )

    print("\nASYNC MCP AGENT TEST COMPLETED!")


if __name__ == "__main__":
    asyncio.run(main())
