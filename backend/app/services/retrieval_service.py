
from app.services.vector_store import get_vector_store


# -------------------------------------------------
# SEARCH BANKING POLICY DOCUMENTS
# -------------------------------------------------

def search_policy_documents(question: str, k: int = 3):

    vector_store = get_vector_store()

    results = vector_store.similarity_search_with_score(
        question,
        k=k
    )

    retrieved_documents = []

    for document, score in results:

        retrieved_documents.append({
            "content": document.page_content,
            "source": document.metadata.get("source"),
            "page": document.metadata.get("page"),
            "score": float(score)
        })

    return retrieved_documents
