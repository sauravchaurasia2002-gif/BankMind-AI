from app.core.config import settings

print("OpenAI API Key Loaded:", bool(settings.OPENAI_API_KEY))
print("OpenAI Model:", settings.OPENAI_MODEL)