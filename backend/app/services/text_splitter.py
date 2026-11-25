
from langchain_text_splitters import RecursiveCharacterTextSplitter

from app.services.pdf_ingestion import load_policy_documents


# -------------------------------------------------
# TEXT CHUNKING CONFIGURATION
# -------------------------------------------------

CHUNK_SIZE = 800
CHUNK_OVERLAP = 150


# -------------------------------------------------
# SPLIT POLICY DOCUMENTS
# -------------------------------------------------

def split_policy_documents():

    # Load all PDF documents
    documents = load_policy_documents()

    # Initialize text splitter
    text_splitter = RecursiveCharacterTextSplitter(
        chunk_size=CHUNK_SIZE,
        chunk_overlap=CHUNK_OVERLAP,
        separators=["\n\n", "\n", " ", ""]
    )

    # Split documents into chunks
    chunks = text_splitter.split_documents(documents)

    print("\nBankMind AI - Text Chunking")
    print("-----------------------------------")

    print(f"Original pages: {len(documents)}")
    print(f"Generated chunks: {len(chunks)}")

    # Display sample chunks
    for index, chunk in enumerate(chunks[:5]):

        print(f"\nChunk {index + 1}")

        print("Source:", chunk.metadata.get("source"))
        print("Page:", chunk.metadata.get("page"))
        print("Chunk Length:", len(chunk.page_content))

        print("\nContent:")
        print(chunk.page_content[:250])

        print("-----------------------------------")

    return chunks
