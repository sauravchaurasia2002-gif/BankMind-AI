from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    DateTime,
    Enum,
    ForeignKey,
    Index,
    UniqueConstraint,
    Numeric,
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT, INTEGER

from app.database.connection import Base


class Loan(Base):

    __tablename__ = "loans"

    loan_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    customer_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "customers.customer_id",
            name="fk_loans_customer",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    branch_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "branches.branch_id",
            name="fk_loans_branch",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    disbursement_account_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "accounts.account_id",
            name="fk_loans_account",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    approved_by_user_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "users.user_id",
            name="fk_loans_approved_by",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    loan_number = Column(
        String(50),
        nullable=False
    )

    loan_type = Column(
        Enum(
            "PERSONAL",
            "HOME",
            "CAR",
            "EDUCATION",
            "BUSINESS"
        ),
        nullable=False
    )

    loan_purpose = Column(
        String(255),
        nullable=True
    )

    principal_amount = Column(
        Numeric(18, 2),
        nullable=False
    )

    interest_rate = Column(
        Numeric(5, 2),
        nullable=False
    )

    tenure_months = Column(
        INTEGER(unsigned=True),
        nullable=False
    )

    emi_amount = Column(
        Numeric(18, 2),
        nullable=True
    )

    outstanding_principal = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    currency_code = Column(
        String(3),
        nullable=False,
        server_default=text("'INR'")
    )

    loan_status = Column(
        Enum(
            "PENDING",
            "UNDER_REVIEW",
            "APPROVED",
            "REJECTED",
            "ACTIVE",
            "CLOSED",
            "DEFAULTED"
        ),
        nullable=False,
        server_default=text("'PENDING'")
    )

    application_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    approved_at = Column(DateTime, nullable=True)

    disbursed_at = Column(DateTime, nullable=True)

    maturity_date = Column(DateTime, nullable=True)

    collateral_description = Column(
        String(255),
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

    customer = relationship(
        "Customer",
        back_populates="loans"
    )

    repayments = relationship(
        "LoanRepayment",
        back_populates="loan"
    )

    approved_by = relationship(
        "User",
        back_populates="approved_loans",
        foreign_keys=[approved_by_user_id]
    )

    __table_args__ = (
        UniqueConstraint(
            "loan_number",
            name="loan_number"
        ),
        Index("idx_loans_customer_id", "customer_id"),
        Index("idx_loans_branch_id", "branch_id"),
        Index("idx_loans_type", "loan_type"),
        Index("idx_loans_status", "loan_status"),
        Index("idx_loans_application_date", "application_at"),
        Index("fk_loans_account", "disbursement_account_id"),
        Index("fk_loans_approved_by", "approved_by_user_id"),
    )

    def __repr__(self):
        return (
            f"<Loan("
            f"loan_id={self.loan_id}, "
            f"loan_number='{self.loan_number}', "
            f"loan_type='{self.loan_type}', "
            f"loan_status='{self.loan_status}'"
            f")>"
        )
