
from pydantic import BaseModel, EmailStr, Field


# -------------------------------------------------
# EMPLOYEE REGISTRATION REQUEST
# -------------------------------------------------

class EmployeeRegisterRequest(BaseModel):

    full_name: str = Field(
        ...,
        min_length=2,
        max_length=150
    )

    email: EmailStr

    password: str = Field(
        ...,
        min_length=8,
        max_length=128
    )

    phone: str | None = Field(
        default=None,
        max_length=20
    )

    branch_id: int | None = None


# -------------------------------------------------
# EMPLOYEE LOGIN REQUEST
# -------------------------------------------------

class EmployeeLoginRequest(BaseModel):

    email: EmailStr

    password: str = Field(
        ...,
        min_length=1,
        max_length=128
    )


# -------------------------------------------------
# JWT TOKEN RESPONSE
# -------------------------------------------------

class TokenResponse(BaseModel):

    access_token: str
    token_type: str = "bearer"


# -------------------------------------------------
# EMPLOYEE PROFILE RESPONSE
# -------------------------------------------------

class EmployeeProfileResponse(BaseModel):

    user_id: int
    full_name: str
    email: EmailStr
    role: str
    branch_id: int | None
    is_active: bool
