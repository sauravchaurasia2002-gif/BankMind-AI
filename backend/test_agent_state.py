
from app.agents.state import BankingAgentState
from langchain_core.messages import HumanMessage


initial_state: BankingAgentState = {
    "question": "How many active loans are there?",
    "messages": [
        HumanMessage(
            content="How many active loans are there?"
        )
    ]
}

print("BankMind AI Agent State")
print("-----------------------")

print("Question:", initial_state["question"])
print("Messages:", len(initial_state["messages"]))
print("Message Type:", type(initial_state["messages"][0]).__name__)

initial_state["intent"] = "loan_summary"

print("Intent:", initial_state["intent"])

print("\nUpdated agent state test successful!")
