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
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Card(Base):

    __tablename__ = "cards"

    card_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    customer_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "customers.customer_id",
            name="fk_cards_customer",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    account_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "accounts.account_id",
            name="fk_cards_account",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    card_number_masked = Column(
        String(25),
        nullable=False
    )

    card_type = Column(
        Enum("DEBIT", "CREDIT"),
        nullable=False
    )

    card_network = Column(
        Enum("VISA", "MASTERCARD", "RUPAY"),
        nullable=False
    )

    card_status = Column(
        Enum(
            "ACTIVE",
            "BLOCKED",
            "EXPIRED",
            "CANCELLED",
            "INACTIVE"
        ),
        nullable=False,
        server_default=text("'ACTIVE'")
    )

    issue_date = Column(Date, nullable=False)

    expiry_date = Column(Date, nullable=False)

    credit_limit = Column(
        Numeric(18, 2),
        nullable=True
    )

    available_credit = Column(
        Numeric(18, 2),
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
        back_populates="cards"
    )

    account = relationship(
        "Account",
        back_populates="cards"
    )

    __table_args__ = (
        UniqueConstraint(
            "card_number_masked",
            name="card_number_masked"
        ),
        Index("idx_cards_customer_id", "customer_id"),
        Index("idx_cards_account_id", "account_id"),
        Index("idx_cards_type", "card_type"),
        Index("idx_cards_status", "card_status"),
        Index("idx_cards_expiry_date", "expiry_date"),
    )

    def __repr__(self):
        return (
            f"<Card("
            f"card_id={self.card_id}, "
            f"card_number_masked='{self.card_number_masked}', "
            f"card_type='{self.card_type}', "
            f"card_status='{self.card_status}'"
            f")>"
        )
