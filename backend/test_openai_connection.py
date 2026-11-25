
from app.services.llm_service import get_llm


def test_openai_connection():

    print("Connecting to OpenAI...")

    llm = get_llm()

    response = llm.invoke(
        "Explain what BankMind AI is in two simple sentences."
    )

    print("\nOpenAI Response:")
    print(response.content)

    print("\nOpenAI connection test successful!")


if __name__ == "__main__":
    test_openai_connection()
