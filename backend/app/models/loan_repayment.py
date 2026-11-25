from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    Date,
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


class LoanRepayment(Base):

    __tablename__ = "loan_repayments"

    repayment_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    loan_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "loans.loan_id",
            name="fk_repayments_loan",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    installment_number = Column(
        INTEGER(unsigned=True),
        nullable=False
    )

    due_date = Column(
        Date,
        nullable=False
    )

    principal_amount = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    interest_amount = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    total_amount = Column(
        Numeric(18, 2),
        nullable=False
    )

    paid_amount = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    payment_status = Column(
        Enum(
            "PENDING",
            "PAID",
            "OVERDUE",
            "PARTIAL",
            "FAILED",
            "WAIVED"
        ),
        nullable=False,
        server_default=text("'PENDING'")
    )

    payment_date = Column(
        DateTime,
        nullable=True
    )

    payment_reference = Column(
        String(100),
        nullable=True
    )

    payment_mode = Column(
        Enum(
            "CASH",
            "UPI",
            "NEFT",
            "RTGS",
            "IMPS",
            "AUTO_DEBIT",
            "CHEQUE",
            "OTHER"
        ),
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

    loan = relationship(
        "Loan",
        back_populates="repayments"
    )

    __table_args__ = (
        UniqueConstraint(
            "loan_id",
            "installment_number",
            name="uq_loan_installment"
        ),
        UniqueConstraint(
            "payment_reference",
            name="payment_reference"
        ),
        Index(
            "idx_repayments_loan_id",
            "loan_id"
        ),
        Index(
            "idx_repayments_due_date",
            "due_date"
        ),
        Index(
            "idx_repayments_status",
            "payment_status"
        ),
    )

    def __repr__(self):
        return (
            f"<LoanRepayment("
            f"repayment_id={self.repayment_id}, "
            f"loan_id={self.loan_id}, "
            f"installment_number={self.installment_number}, "
            f"payment_status='{self.payment_status}'"
            f")>"
        )
