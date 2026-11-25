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
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Account(Base):

    __tablename__ = "accounts"

    account_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    customer_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "customers.customer_id",
            name="fk_accounts_customer",
            ondelete="RESTRICT",
            onupdate="CASCADE"
        ),
        nullable=False
    )

    branch_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "branches.branch_id",
            name="fk_accounts_branch",
            ondelete="RESTRICT",
            onupdate="CASCADE"
        ),
        nullable=False
    )

    account_number = Column(String(30), nullable=False)

    account_type = Column(
        Enum("SAVINGS", "CURRENT", "SALARY", "FIXED_DEPOSIT"),
        nullable=False
    )

    currency_code = Column(
        CHAR(3),
        nullable=False,
        server_default=text("'INR'")
    )

    available_balance = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    ledger_balance = Column(
        Numeric(18, 2),
        nullable=False,
        server_default=text("0.00")
    )

    account_status = Column(
        Enum("ACTIVE", "DORMANT", "FROZEN", "CLOSED"),
        nullable=False,
        server_default=text("'ACTIVE'")
    )

    opened_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    closed_at = Column(DateTime, nullable=True)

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
        back_populates="accounts"
    )

    cards = relationship(
        "Card",
        back_populates="account"
    )

    outgoing_transactions = relationship(
        "Transaction",
        back_populates="from_account",
        foreign_keys="Transaction.from_account_id"
    )

    incoming_transactions = relationship(
        "Transaction",
        back_populates="to_account",
        foreign_keys="Transaction.to_account_id"
    )

    beneficiaries = relationship(
        "Beneficiary",
        back_populates="account"
    )

    __table_args__ = (
        UniqueConstraint("account_number", name="account_number"),
        Index("idx_accounts_customer_id", "customer_id"),
        Index("idx_accounts_branch_id", "branch_id"),
        Index("idx_accounts_type", "account_type"),
        Index("idx_accounts_status", "account_status"),
    )

    def __repr__(self):
        return (
            f"<Account("
            f"account_id={self.account_id}, "
            f"account_number='{self.account_number}', "
            f"account_type='{self.account_type}'"
            f")>"
        )
