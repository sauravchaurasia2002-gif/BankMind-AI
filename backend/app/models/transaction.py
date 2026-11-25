from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    CHAR,
    DateTime,
    Enum,
    ForeignKey,
    Index,
    UniqueConstraint,
    Numeric,
    text
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Transaction(Base):

    __tablename__ = "transactions"

    transaction_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    from_account_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "accounts.account_id",
            name="fk_transactions_from_account",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    to_account_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "accounts.account_id",
            name="fk_transactions_to_account",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    transaction_reference = Column(
        String(50),
        nullable=False
    )

    transaction_type = Column(
        Enum(
            "DEPOSIT",
            "WITHDRAWAL",
            "TRANSFER",
            "INTEREST",
            "FEE",
            "LOAN_DISBURSEMENT",
            "LOAN_REPAYMENT"
        ),
        nullable=False
    )

    amount = Column(
        Numeric(18, 2),
        nullable=False
    )

    currency_code = Column(
        CHAR(3),
        nullable=False,
        server_default=text("'INR'")
    )

    transaction_status = Column(
        Enum(
            "PENDING",
            "COMPLETED",
            "FAILED",
            "REVERSED"
        ),
        nullable=False,
        server_default=text("'PENDING'")
    )

    transaction_channel = Column(
        Enum(
            "BRANCH",
            "ATM",
            "ONLINE",
            "MOBILE",
            "UPI",
            "NEFT",
            "RTGS",
            "IMPS",
            "SYSTEM"
        ),
        nullable=False,
        server_default=text("'BRANCH'")
    )

    description = Column(
        String(255),
        nullable=True
    )

    transaction_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    created_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    from_account = relationship(
        "Account",
        back_populates="outgoing_transactions",
        foreign_keys=[from_account_id]
    )

    to_account = relationship(
        "Account",
        back_populates="incoming_transactions",
        foreign_keys=[to_account_id]
    )

    __table_args__ = (
        UniqueConstraint(
            "transaction_reference",
            name="transaction_reference"
        ),
        Index(
            "idx_transactions_from_account",
            "from_account_id"
        ),
        Index(
            "idx_transactions_to_account",
            "to_account_id"
        ),
        Index(
            "idx_transactions_date",
            "transaction_at"
        ),
        Index(
            "idx_transactions_type",
            "transaction_type"
        ),
        Index(
            "idx_transactions_status",
            "transaction_status"
        ),
    )

    def __repr__(self):
        return (
            f"<Transaction("
            f"transaction_id={self.transaction_id}, "
            f"transaction_reference='{self.transaction_reference}', "
            f"transaction_type='{self.transaction_type}', "
            f"amount={self.amount}"
            f")>"
        )
