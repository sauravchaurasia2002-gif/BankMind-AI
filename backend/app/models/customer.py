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
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Customer(Base):

    __tablename__ = "customers"

    # Primary key
    customer_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    # Branch relationship
    branch_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "branches.branch_id",
            name="fk_customers_branch",
            ondelete="RESTRICT",
            onupdate="CASCADE"
        ),
        nullable=False
    )

    # Customer identification
    customer_number = Column(
        String(30),
        nullable=False
    )

    first_name = Column(
        String(75),
        nullable=False
    )

    last_name = Column(
        String(75),
        nullable=False
    )

    # Personal information
    date_of_birth = Column(
        Date,
        nullable=True
    )

    email = Column(
        String(150),
        nullable=True
    )

    phone = Column(
        String(20),
        nullable=True
    )

    # Address information
    address = Column(
        String(255),
        nullable=True
    )

    city = Column(
        String(100),
        nullable=True
    )

    state = Column(
        String(100),
        nullable=True
    )

    postal_code = Column(
        String(10),
        nullable=True
    )

    country = Column(
        String(50),
        nullable=False,
        server_default=text("'India'")
    )

    # KYC status
    kyc_status = Column(
        Enum("PENDING", "VERIFIED", "REJECTED"),
        nullable=False,
        server_default=text("'PENDING'")
    )

    # Customer status
    customer_status = Column(
        Enum("ACTIVE", "INACTIVE", "BLOCKED"),
        nullable=False,
        server_default=text("'ACTIVE'")
    )

    # Audit timestamps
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

    branch = relationship(
        "Branch",
        back_populates="customers"
    )

    accounts = relationship(
        "Account",
        back_populates="customer"
    )

    cards = relationship(
        "Card",
        back_populates="customer"
    )

    loans = relationship(
        "Loan",
        back_populates="customer"
    )

    beneficiaries = relationship(
        "Beneficiary",
        back_populates="customer"
    )

    notifications = relationship(
        "Notification",
        back_populates="customer"
    )

    # Table constraints and indexes
    __table_args__ = (
        UniqueConstraint(
            "customer_number",
            name="customer_number"
        ),

        Index(
            "idx_customers_branch_id",
            "branch_id"
        ),

        Index(
            "idx_customers_name",
            "last_name",
            "first_name"
        ),

        Index(
            "idx_customers_kyc_status",
            "kyc_status"
        ),

        Index(
            "idx_customers_status",
            "customer_status"
        ),
    )

    def __repr__(self):
        return (
            f"<Customer("
            f"customer_id={self.customer_id}, "
            f"customer_number='{self.customer_number}', "
            f"name='{self.first_name} {self.last_name}'"
            f")>"
        )
