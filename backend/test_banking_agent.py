
from langchain_core.messages import HumanMessage

from app.agents.banking_agent import banking_agent


def test_banking_agent():

    print("Starting BankMind AI Banking Agent...")

    question = "How many loan repayments have been paid?"

    print("\nEmployee Question:")
    print(question)

    initial_state = {
        "question": question,
        "messages": [
            HumanMessage(content=question)
        ]
    }

    # Execute the LangGraph agent
    result = banking_agent.invoke(initial_state)

    print("\nBankMind AI Response:")
    print(result.get("answer", ""))

    print("\nAgent execution completed successfully!")


if __name__ == "__main__":
    test_banking_agent()
