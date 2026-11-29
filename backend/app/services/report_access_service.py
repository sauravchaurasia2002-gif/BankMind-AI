
from fastapi import HTTPException, status
from sqlalchemy.orm import Session

from app.models.user import User


def get_report_access(db: Session, user_id: int) -> dict:
    """
    Retrieve trusted report access information
    from the database for an authenticated user.
    """

    user = (
        db.query(User)
        .filter(User.user_id == user_id)
        .first()
    )

    if user is None or not user.is_active:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="User is not authorized to access banking reports."
        )

    if user.role == "SYSTEM_ADMIN":
        return {
            "user_id": user.user_id,
            "role": user.role,
            "branch_id": None,
            "all_branches": True
        }

    if user.role not in ("BANK_EMPLOYEE", "BANK_MANAGER"):
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Your role cannot access banking reports."
        )

    if user.branch_id is None:
        raise HTTPException(
            status_code=status.HTTP_403_FORBIDDEN,
            detail="Your account is not assigned to a branch."
        )

    return {
        "user_id": user.user_id,
        "role": user.role,
        "branch_id": user.branch_id,
        "all_branches": False
    }
