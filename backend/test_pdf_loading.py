
from app.services.pdf_ingestion import load_policy_documents


def test_pdf_loading():

    documents = load_policy_documents()

    print("\nTesting extracted PDF content")
    print("-----------------------------------")

    for document in documents:

        print("\nSource:", document.metadata.get("source"))
        print("Page:", document.metadata.get("page"))

        print("\nExtracted Text:")
        print(document.page_content[:300])

        print("-----------------------------------")

    print("\nPDF LOADING TEST COMPLETED SUCCESSFULLY!")


if __name__ == "__main__":
    test_pdf_loading()
