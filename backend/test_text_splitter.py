
from app.services.text_splitter import split_policy_documents


if __name__ == "__main__":

    chunks = split_policy_documents()

    print("\nTEXT CHUNKING TEST COMPLETED SUCCESSFULLY!")

    print("Total chunks generated:", len(chunks))
