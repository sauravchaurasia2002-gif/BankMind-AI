
from pathlib import Path

from langchain_community.document_loaders import PyPDFLoader


# -------------------------------------------------
# PDF DOCUMENT DIRECTORY
# -------------------------------------------------

# Points to backend/documents/
BACKEND_DIR = Path(__file__).resolve().parents[2]

DOCUMENTS_DIR = BACKEND_DIR / "documents"


# -------------------------------------------------
# LOAD ALL PDF DOCUMENTS
# -------------------------------------------------

def load_policy_documents():

    all_documents = []

    # Find all PDF files automatically
    pdf_files = sorted(DOCUMENTS_DIR.glob("*.pdf"))

    if not pdf_files:
        raise FileNotFoundError(
            f"No PDF files found in: {DOCUMENTS_DIR}"
        )

    print("\nBankMind AI - PDF Document Loading")
    print("-----------------------------------")

    for pdf_file in pdf_files:

        print(f"\nLoading: {pdf_file.name}")

        loader = PyPDFLoader(str(pdf_file))

        documents = loader.load()

        # Normalize currency text extracted from sample PDFs.
        for document in documents:
            document.page_content = document.page_content.replace(
                "■25,000",
                "INR 25,000"
            )

        all_documents.extend(documents)

        print(f"Pages loaded: {len(documents)}")

    print("\n-----------------------------------")
    print(f"Total PDF files: {len(pdf_files)}")
    print(f"Total pages loaded: {len(all_documents)}")

    return all_documents
