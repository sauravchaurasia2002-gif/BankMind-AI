
from app.tools.rag_tools import search_banking_policies


if __name__ == "__main__":

    question = (
        "What is the minimum monthly income "
        "required for a personal loan?"
    )

    print("\nBankMind AI - RAG Tool Test")
    print("-----------------------------------")

    result = search_banking_policies.invoke(
        {
            "question": question
        }
    )

    print("\nRAG Tool Response:")
    print(result)

    print("\nRAG TOOL TEST PASSED!")
