
from app.services.vector_store import create_vector_store


if __name__ == "__main__":

    vector_store = create_vector_store()

    print("\nCHROMADB VECTOR STORE TEST PASSED!")
