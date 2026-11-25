
from datetime import datetime, timedelta, timezone

import jwt

from pwdlib import PasswordHash

from app.core.config import settings

import bcrypt

from pwdlib.exceptions import UnknownHashError


# -------------------------------------------------
# PASSWORD HASHING CONFIGURATION
# -------------------------------------------------

password_hash = PasswordHash.recommended()


# -------------------------------------------------
# HASH PASSWORD
# -------------------------------------------------

def hash_password(password: str) -> str:
    """
    Convert a plain-text password into
    a secure Argon2 password hash.
    """
    return password_hash.hash(password)


# -------------------------------------------------
# VERIFY PASSWORD
# -------------------------------------------------

def verify_password(
    plain_password: str,
    hashed_password: str
) -> bool:
    """
    Verify a password against either a bcrypt
    hash or an Argon2 hash.
    """

    # Check whether the stored password uses bcrypt.
    if hashed_password.startswith(
        ("$2a$", "$2b$", "$2y$")
    ):
        try:
            return bcrypt.checkpw(
                plain_password.encode("utf-8"),
                hashed_password.encode("utf-8")
            )
        except (ValueError, TypeError):
            return False

    # Otherwise, verify using Argon2.
    try:
        return password_hash.verify(
            plain_password,
            hashed_password
        )
    except (UnknownHashError, ValueError, TypeError):
        return False


# -------------------------------------------------
# CREATE JWT ACCESS TOKEN
# -------------------------------------------------

def create_access_token(
    data: dict,
    expires_delta: timedelta | None = None
) -> str:

    to_encode = data.copy()

    if expires_delta:
        expire = datetime.now(timezone.utc) + expires_delta
    else:
        expire = datetime.now(timezone.utc) + timedelta(
            minutes=settings.JWT_ACCESS_TOKEN_EXPIRE_MINUTES
        )

    to_encode.update({
        "exp": expire,
        "iat": datetime.now(timezone.utc)
    })

    encoded_jwt = jwt.encode(
        to_encode,
        settings.JWT_SECRET_KEY,
        algorithm=settings.JWT_ALGORITHM
    )

    return encoded_jwt


# -------------------------------------------------
# VERIFY AND DECODE JWT TOKEN
# -------------------------------------------------

def decode_access_token(token: str) -> dict:

    payload = jwt.decode(
        token,
        settings.JWT_SECRET_KEY,
        algorithms=[settings.JWT_ALGORITHM]
    )

    return payload
