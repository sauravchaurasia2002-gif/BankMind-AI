
from app.services.auth_service import (
    hash_password,
    verify_password,
    create_access_token,
    decode_access_token
)


print("\nBankMind AI - Authentication Service Test")
print("-----------------------------------")


# Test 1: Password hashing
password = "BankMind_Test@123"

hashed_password = hash_password(password)

assert hashed_password != password

print("PASS: Password hashing successful")


# Test 2: Password verification
assert verify_password(
    password,
    hashed_password
)

assert not verify_password(
    "WrongPassword@123",
    hashed_password
)

print("PASS: Password verification successful")


# Test 3: JWT creation
token = create_access_token({
    "sub": "1001",
    "role": "BANK_EMPLOYEE"
})

assert token

print("PASS: JWT token creation successful")


# Test 4: JWT decoding
payload = decode_access_token(token)

assert payload["sub"] == "1001"
assert payload["role"] == "BANK_EMPLOYEE"
assert "exp" in payload

print("PASS: JWT token decoding successful")


print("\nALL AUTHENTICATION SERVICE TESTS PASSED!")
