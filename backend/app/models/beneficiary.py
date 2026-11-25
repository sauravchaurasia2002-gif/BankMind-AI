from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    DateTime,
    Enum,
    ForeignKey,
    Index,
    UniqueConstraint,
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Beneficiary(Base):

    __tablename__ = "beneficiaries"

    beneficiary_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    customer_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "customers.customer_id",
            name="fk_beneficiaries_customer",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=False
    )

    beneficiary_account_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "accounts.account_id",
            name="fk_beneficiaries_account",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    beneficiary_name = Column(
        String(150),
        nullable=False
    )

    nickname = Column(
        String(50),
        nullable=True
    )

    beneficiary_type = Column(
        Enum("INTERNAL", "EXTERNAL"),
        nullable=False
    )

    beneficiary_account_number = Column(
        String(30),
        nullable=False
    )

    bank_name = Column(
        String(150),
        nullable=True
    )

    ifsc_code = Column(
        String(11),
        nullable=True
    )

    account_type = Column(
        Enum("SAVINGS", "CURRENT"),
        nullable=False,
        server_default=text("'SAVINGS'")
    )

    beneficiary_status = Column(
        Enum("ACTIVE", "INACTIVE"),
        nullable=False,
        server_default=text("'ACTIVE'")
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
        back_populates="beneficiaries"
    )

    account = relationship(
        "Account",
        back_populates="beneficiaries"
    )

    __table_args__ = (
        UniqueConstraint(
            "customer_id",
            "beneficiary_account_number",
            name="uq_customer_beneficiary_account"
        ),
        Index(
            "idx_beneficiaries_customer_id",
            "customer_id"
        ),
        Index(
            "idx_beneficiaries_account_id",
            "beneficiary_account_id"
        ),
        Index(
            "idx_beneficiaries_status",
            "beneficiary_status"
        ),
    )

    def __repr__(self):
        return (
            f"<Beneficiary("
            f"beneficiary_id={self.beneficiary_id}, "
            f"beneficiary_name='{self.beneficiary_name}', "
            f"beneficiary_type='{self.beneficiary_type}', "
            f"beneficiary_status='{self.beneficiary_status}'"
            f")>"
        )
