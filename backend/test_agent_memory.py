
from langchain_core.messages import HumanMessage

from app.agents.banking_agent import banking_agent


def test_agent_memory():

    config = {
        "configurable": {
            "thread_id": "bankmind_memory_test_001"
        }
    }

    # First question
    question_1 = "How many active loans are there?"

    print("\nEmployee:", question_1)

    result_1 = banking_agent.invoke(
        {
            "messages": [
                HumanMessage(content=question_1)
            ]
        },
        config=config
    )

    print("\nBankMind AI:", result_1.get("answer", ""))

    # Second question - follow-up
    question_2 = "What is their outstanding principal?"

    print("\nEmployee:", question_2)

    result_2 = banking_agent.invoke(
        {
            "messages": [
                HumanMessage(content=question_2)
            ]
        },
        config=config
    )

    print("\nBankMind AI:", result_2.get("answer", ""))


if __name__ == "__main__":
    test_agent_memory()
