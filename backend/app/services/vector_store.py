
from pathlib import Path
import uuid

from langchain_chroma import Chroma

from app.services.embedding_service import get_embedding_model
from app.services.text_splitter import split_policy_documents


# -------------------------------------------------
# CHROMA DATABASE CONFIGURATION
# -------------------------------------------------

BACKEND_DIR = Path(__file__).resolve().parents[2]

CHROMA_DIR = BACKEND_DIR / "chroma_db"

COLLECTION_NAME = "bankmind_banking_policies"


# -------------------------------------------------
# GENERATE STABLE DOCUMENT IDS
# -------------------------------------------------

def generate_document_ids(chunks):

    document_ids = []

    for index, chunk in enumerate(chunks):

        source = chunk.metadata.get("source", "unknown")
        page = chunk.metadata.get("page", 0)

        # Stable ID based on source, page and chunk position
        unique_key = f"{source}|{page}|{index}"

        document_id = str(
            uuid.uuid5(
                uuid.NAMESPACE_URL,
                unique_key
            )
        )

        document_ids.append(document_id)

    return document_ids


# -------------------------------------------------
# CREATE OR UPDATE VECTOR DATABASE
# -------------------------------------------------

def create_vector_store():

    print("\nBankMind AI - ChromaDB Vector Store")
    print("-----------------------------------")

    # Step 1: Generate text chunks
    chunks = split_policy_documents()

    # Step 2: Generate stable IDs
    document_ids = generate_document_ids(chunks)

    # Step 3: Initialize embedding model
    embeddings = get_embedding_model()

    # Step 4: Connect to persistent ChromaDB
    vector_store = Chroma(
        collection_name=COLLECTION_NAME,
        embedding_function=embeddings,
        persist_directory=str(CHROMA_DIR)
    )

    print("\nConnecting to ChromaDB...")

    # Step 5: Get existing records
    existing_records = vector_store._collection.get(
        include=["metadatas"]
    )

    existing_ids = existing_records["ids"]
    existing_metadatas = existing_records["metadatas"] or []

    # Identify source documents being re-indexed
    current_sources = {
        chunk.metadata.get("source", "unknown")
        for chunk in chunks
    }

    # Find old records belonging to these sources
    old_ids = [
        record_id
        for record_id, metadata in zip(
            existing_ids,
            existing_metadatas
        )
        if metadata
        and metadata.get("source") in current_sources
    ]

    # Step 6: Add or update documents using stable IDs
    vector_store.add_documents(
        documents=chunks,
        ids=document_ids
    )

    # Step 7: Remove obsolete records
    # This handles cases where a document has fewer chunks
    obsolete_ids = [
        record_id
        for record_id in old_ids
        if record_id not in document_ids
    ]

    if obsolete_ids:
        vector_store.delete(ids=obsolete_ids)

    print("\nDocuments stored or updated successfully!")

    print("Collection:", COLLECTION_NAME)

    print("Storage location:", CHROMA_DIR)

    print("Chunks processed:", len(chunks))

    print("Existing records found:", len(existing_ids))

    print("Obsolete records removed:", len(obsolete_ids))

    print(
        "Total records in collection:",
        vector_store._collection.count()
    )

    return vector_store


# -------------------------------------------------
# LOAD EXISTING VECTOR STORE
# -------------------------------------------------

def get_vector_store():

    embeddings = get_embedding_model()

    vector_store = Chroma(
        collection_name=COLLECTION_NAME,
        embedding_function=embeddings,
        persist_directory=str(CHROMA_DIR)
    )

    return vector_store
