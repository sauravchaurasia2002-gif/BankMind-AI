
from app.services.retrieval_service import search_policy_documents


if __name__ == "__main__":

    question = (
        "What is the minimum monthly income "
        "required for a personal loan?"
    )

    print("\nBankMind AI - Semantic Search Test")
    print("-----------------------------------")

    print("\nEmployee Question:")
    print(question)

    results = search_policy_documents(question, k=3)

    print("\nRetrieved Policy Documents:")

    for index, result in enumerate(results, start=1):

        print(f"\nResult {index}")

        print("Source:", result["source"])
        print("Page:", result["page"])
        print("Distance Score:", result["score"])

        print("\nContent:")
        print(result["content"])

        print("-----------------------------------")

    print("\nSEMANTIC SEARCH TEST COMPLETED!")
