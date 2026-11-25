
from langgraph.graph import StateGraph, START, END
from langgraph.prebuilt import ToolNode, tools_condition
from langgraph.checkpoint.memory import InMemorySaver

from langchain_core.messages import SystemMessage

from app.agents.state import BankingAgentState
from app.services.llm_service import get_llm
from app.tools.banking_tools import BANKING_TOOLS
from app.tools.rag_tools import search_banking_policies


# Combine MySQL banking tools and RAG policy search tool
ALL_AGENT_TOOLS = BANKING_TOOLS + [
    search_banking_policies
]


SYSTEM_PROMPT = """
You are BankMind AI, an intelligent banking assistant
designed to help bank employees understand banking
reports and banking policy documents.

You have access to the following tools:

MYSQL BANKING REPORT TOOLS:
1. get_loan_summary
2. get_loans_by_type
3. get_repayment_summary
4. get_overdue_repayments

RAG POLICY SEARCH TOOL:
5. search_banking_policies

IMPORTANT INSTRUCTIONS:

1. For current banking figures, loan counts,
   repayment amounts and financial reports,
   use the appropriate MySQL banking tools.

2. For policy questions about loan eligibility,
   required documents, KYC, repayment procedures
   and overdue management, use the RAG policy tool.

3. If a question requires both banking figures
   and policy information, use both appropriate tools.

4. Never invent banking figures or policy rules.

5. Base policy answers on retrieved document content.

6. Mention the source PDF filename and page number
   when answering policy questions.

7. If relevant information is not found in the
   retrieved documents, clearly explain that.

8. The current policy PDFs are fictional sample
   documents created for software demonstration.
   Never present their contents as actual bank
   policy, legal advice or regulatory guidance.

9. Explain financial and policy information
   in simple professional English.

10. Remember previous messages in the conversation
    and understand follow-up questions.

11. Do not execute unauthorized banking operations.
"""


llm = get_llm()

llm_with_tools = llm.bind_tools(ALL_AGENT_TOOLS)


def call_model(state: BankingAgentState):

    messages = [
        SystemMessage(content=SYSTEM_PROMPT)
    ] + state["messages"]

    response = llm_with_tools.invoke(messages)

    return {
        "messages": [response],
        "answer": response.content
    }


def build_banking_agent():

    workflow = StateGraph(BankingAgentState)

    workflow.add_node("assistant", call_model)

    workflow.add_node(
        "tools",
        ToolNode(ALL_AGENT_TOOLS)
    )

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


banking_agent = build_banking_agent()
