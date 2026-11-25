
from datetime import datetime, timezone

from fastapi import APIRouter, Depends, HTTPException, status
from sqlalchemy.orm import Session

from app.database.connection import get_db
from app.models.user import User
from app.schemas.auth import (
    EmployeeRegisterRequest,
    EmployeeLoginRequest,
    TokenResponse,
    EmployeeProfileResponse
)
from app.services.auth_service import (
    hash_password,
    verify_password,
    create_access_token
)
from app.core.security import get_current_user, require_roles
from fastapi.security import OAuth2PasswordRequestForm

from fastapi import Request
from app.models.audit_log import AuditLog

router = APIRouter(
    prefix="/auth",
    tags=["Authentication"]
)


# -------------------------------------------------
# EMPLOYEE REGISTRATION
# -------------------------------------------------

@router.post(
    "/register",
    status_code=status.HTTP_201_CREATED
)
def register_employee(
    request: EmployeeRegisterRequest,
    db: Session = Depends(get_db)
):

    existing_user = db.query(User).filter(
        User.email == request.email
    ).first()

    if existing_user:
        raise HTTPException(
            status_code=409,
            detail="An account with this email already exists."
        )

    # Validate branch if supplied
    if request.branch_id is not None:

        from app.models.branch import Branch

        branch = db.query(Branch).filter(
            Branch.branch_id == request.branch_id
        ).first()

        if branch is None:
            raise HTTPException(
                status_code=400,
                detail="The selected branch does not exist."
            )

    new_user = User(
        full_name=request.full_name,
        email=request.email,
        password_hash=hash_password(request.password),
        phone=request.phone,
        branch_id=request.branch_id,
        role="BANK_EMPLOYEE",
        is_active=True
    )

    try:

        db.add(new_user)
        db.commit()
        db.refresh(new_user)

    except Exception:
        db.rollback()
        raise HTTPException(
            status_code=500,
            detail="Unable to register employee."
        )

    return {
        "message": "Employee registered successfully.",
        "user_id": new_user.user_id,
        "full_name": new_user.full_name,
        "email": new_user.email,
        "role": new_user.role
    }


# -------------------------------------------------
# EMPLOYEE LOGIN
# -------------------------------------------------


@router.post(
    "/login",
    response_model=TokenResponse
)
def login_employee(
    request: Request,
    form_data: OAuth2PasswordRequestForm = Depends(),
    db: Session = Depends(get_db)
):

    # Find employee using email
    user = db.query(User).filter(
        User.email == form_data.username
    ).first()

    # Validate password
    if (
        user is None
        or not verify_password(
            form_data.password,
            user.password_hash
        )
    ):
        raise HTTPException(
            status_code=401,
            detail="Invalid email or password."
        )

    # Check employee account status
    if not user.is_active:
        raise HTTPException(
            status_code=403,
            detail="Your employee account is inactive."
        )

    # Update last login timestamp
    user.last_login_at = datetime.now(timezone.utc)

    # Create login audit record
    login_audit = AuditLog(
        user_id=user.user_id,
        actor_type="USER",
        actor_name=user.full_name,
        action="USER_LOGIN",
        entity_type="USER",
        entity_id=str(user.user_id),
        description=f"Employee {user.full_name} logged into BankMind AI.",
        ip_address=(
            request.client.host
            if request.client else None
        ),
        user_agent=request.headers.get("user-agent")
    )

    db.add(login_audit)

    # Save login timestamp and audit record
    db.commit()

    # Generate JWT token
    access_token = create_access_token({
        "sub": str(user.user_id),
        "role": user.role
    })

    return {
        "access_token": access_token,
        "token_type": "bearer"
    }



# -------------------------------------------------
# GET LOGGED-IN EMPLOYEE PROFILE
# -------------------------------------------------

@router.get(
    "/me",
    response_model=EmployeeProfileResponse
)
def get_employee_profile(
    current_user: User = Depends(get_current_user)
):

    return {
        "user_id": current_user.user_id,
        "full_name": current_user.full_name,
        "email": current_user.email,
        "role": current_user.role,
        "branch_id": current_user.branch_id,
        "is_active": current_user.is_active
    }


