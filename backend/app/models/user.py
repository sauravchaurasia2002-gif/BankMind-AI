from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    DateTime,
    Enum,
    Boolean,
    ForeignKey,
    Index,
    UniqueConstraint,
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class User(Base):

    __tablename__ = "users"

    user_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    branch_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "branches.branch_id",
            name="fk_users_branch",
            ondelete="RESTRICT",
            onupdate="CASCADE"
        ),
        nullable=True
    )

    full_name = Column(
        String(150),
        nullable=False
    )

    email = Column(
        String(150),
        nullable=False
    )

    password_hash = Column(
        String(255),
        nullable=False
    )

    role = Column(
        Enum(
            "BANK_EMPLOYEE",
            "BANK_MANAGER",
            "SYSTEM_ADMIN"
        ),
        nullable=False,
        server_default=text("'BANK_EMPLOYEE'")
    )

    phone = Column(
        String(20),
        nullable=True
    )

    is_active = Column(
        Boolean,
        nullable=False,
        server_default=text("1")
    )

    last_login_at = Column(
        DateTime,
        nullable=True
    )

    created_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    updated_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP"),
        server_onupdate=FetchedValue()
    )

    notifications = relationship(
        "Notification",
        back_populates="user"
    )

    audit_logs = relationship(
        "AuditLog",
        back_populates="user"
    )

    approved_loans = relationship(
        "Loan",
        back_populates="approved_by"
    )

    __table_args__ = (
        UniqueConstraint(
            "email",
            name="email"
        ),
        Index("idx_users_branch_id", "branch_id"),
        Index("idx_users_role", "role"),
    )

    def __repr__(self):
        return (
            f"<User("
            f"user_id={self.user_id}, "
            f"full_name='{self.full_name}', "
            f"email='{self.email}', "
            f"role='{self.role}'"
            f")>"
        )
