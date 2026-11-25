
from app.services.embedding_service import get_embedding_model


def test_embeddings():

    print("\nBankMind AI - OpenAI Embedding Test")
    print("-----------------------------------")

    embeddings = get_embedding_model()

    sample_text = (
        "The minimum monthly income for a "
        "personal loan is ₹25,000."
    )

    print("\nGenerating embedding...")

    vector = embeddings.embed_query(sample_text)

    print("Embedding generated successfully!")

    print("Vector dimensions:", len(vector))

    print("First 10 vector values:", vector[:10])

    print("\nOPENAI EMBEDDING TEST PASSED!")


if __name__ == "__main__":
    test_embeddings()
