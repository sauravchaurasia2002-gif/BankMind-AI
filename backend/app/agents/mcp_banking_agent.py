
from langgraph.graph import StateGraph, START, END
from langgraph.prebuilt import ToolNode, tools_condition
from langgraph.checkpoint.memory import InMemorySaver

from langchain_core.messages import SystemMessage

from app.agents.state import BankingAgentState
from app.services.llm_service import get_llm
from app.services.mcp_client import create_mcp_client


SYSTEM_PROMPT = """
You are BankMind AI, an intelligent banking assistant
designed to help bank employees understand banking
reports and banking policy documents.

You access banking capabilities through MCP tools.

INSTRUCTIONS:

1. Use loan portfolio tools for current loan figures.
2. Use loans-by-type tools for loan category questions.
3. Use repayment tools for payment status questions.
4. Use overdue tools for overdue installment questions.
5. Use policy search for eligibility, KYC, required
   documents and banking procedure questions.
6. Use multiple tools when required.
7. Never invent banking figures or policy rules.
8. Base answers on actual tool results.
9. Mention PDF filename and page for policy answers.
10. Available policy PDFs are fictional sample
    documents for software demonstration only.
11. Never present sample policies as actual bank
    policy or regulatory guidance.
12. Explain information in simple professional English.
13. Remember previous messages in the conversation.
14. Do not execute unauthorized banking operations.
15. If a tool returns an error, clearly explain that
    the requested information could not be retrieved.
    Never present an error as a successful report.
"""


async def build_mcp_banking_agent(authenticated_user_id: int):

    if not authenticated_user_id:
        raise ValueError("Authenticated user ID is required.")

    llm = get_llm()

    # Create an MCP client dedicated to this authenticated user.
    client = create_mcp_client(authenticated_user_id)

    tools = await client.get_tools()

    print("\nMCP-powered LangGraph Agent")
    print("-----------------------------------")
    print("Authenticated user ID:", authenticated_user_id)
    print("Discovered tools:", len(tools))

    for tool in tools:
        print("-", tool.name)

    llm_with_tools = llm.bind_tools(tools)

    async def call_model(state: BankingAgentState):

        messages = [
            SystemMessage(content=SYSTEM_PROMPT)
        ] + state["messages"]

        response = await llm_with_tools.ainvoke(messages)

        return {
            "messages": [response],
            "answer": response.content
        }

    workflow = StateGraph(BankingAgentState)

    workflow.add_node("assistant", call_model)
    workflow.add_node("tools", ToolNode(tools))

    workflow.add_edge(START, "assistant")

    workflow.add_conditional_edges(
        "assistant",
        tools_condition,
        {
            "tools": "tools",
            END: END
        }
    )

    workflow.add_edge("tools", "assistant")

    graph = workflow.compile(
        checkpointer=InMemorySaver()
    )

    return graph
