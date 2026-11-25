
from langchain_core.messages import HumanMessage

from app.agents.banking_agent import banking_agent


def test_agent_question(question, conversation_id):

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

    result = banking_agent.invoke(
        initial_state,
        config=config
    )

    answer = result.get("answer", "")

    print("\nBankMind AI Answer:")
    print(answer)

    print("\n-----------------------------------")


if __name__ == "__main__":

    print("\nBankMind AI - Combined Agent Test")
    print("===================================")

    # Test 1: RAG policy question
    test_agent_question(
        "What is the minimum monthly income required for a personal loan?",
        "rag_test_001"
    )

    # Test 2: MySQL banking question
    test_agent_question(
        "How many active loans are there?",
        "mysql_test_001"
    )

    print("\nCOMBINED AGENT TEST COMPLETED!")
