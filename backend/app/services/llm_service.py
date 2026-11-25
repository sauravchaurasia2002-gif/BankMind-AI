
from langchain_openai import ChatOpenAI

from app.core.config import settings


def get_llm():
    """
    Create and return the OpenAI chat model.
    """

    llm = ChatOpenAI(
        model=settings.OPENAI_MODEL,
        api_key=settings.OPENAI_API_KEY,
        temperature=0
    )

    return llm
