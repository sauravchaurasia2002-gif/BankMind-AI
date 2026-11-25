from app.core.config import settings

print("\nBankMind AI - JWT Configuration Test")
print("-----------------------------------")

print("JWT Secret Loaded:", bool(settings.JWT_SECRET_KEY))
print("JWT Algorithm:", settings.JWT_ALGORITHM)
print(
    "Token Expiry:",
    settings.JWT_ACCESS_TOKEN_EXPIRE_MINUTES,
    "minutes"
)

assert settings.JWT_SECRET_KEY
assert settings.JWT_ALGORITHM == "HS256"
assert settings.JWT_ACCESS_TOKEN_EXPIRE_MINUTES == 30

print("\nJWT CONFIGURATION TEST PASSED!")