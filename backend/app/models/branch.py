from sqlalchemy.orm import relationship
from sqlalchemy import (
    Column,
    String,
    DateTime,
    Boolean,
    Index,
    UniqueConstraint,
    text,
    FetchedValue
)
from sqlalchemy.dialects.mysql import BIGINT

from app.database.connection import Base


class Branch(Base):

    __tablename__ = "branches"

    # Primary key
    branch_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    # Branch identification
    branch_code = Column(
        String(20),
        nullable=False
    )

    branch_name = Column(
        String(100),
        nullable=False
    )

    # Address information
    address = Column(
        String(255),
        nullable=False
    )

    city = Column(
        String(100),
        nullable=False
    )

    state = Column(
        String(100),
        nullable=False
    )

    postal_code = Column(
        String(10),
        nullable=False
    )

    country = Column(
        String(50),
        nullable=False,
        server_default=text("'India'")
    )

    # Contact information
    phone = Column(
        String(20),
        nullable=True
    )

    email = Column(
        String(150),
        nullable=True
    )

    # Branch status
    is_active = Column(
        Boolean,
        nullable=False,
        server_default=text("1")
    )

    # Timestamps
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

    customers = relationship(
        "Customer",
        back_populates="branch"
    )

    # Table constraints and indexes
    __table_args__ = (
        UniqueConstraint(
            "branch_code",
            name="branch_code"
        ),

        Index(
            "idx_branches_city",
            "city"
        ),

        Index(
            "idx_branches_status",
            "is_active"
        ),
    )

    def __repr__(self):

        return (
            f"<Branch("
            f"branch_id={self.branch_id}, "
            f"branch_code='{self.branch_code}', "
            f"branch_name='{self.branch_name}'"
            f")>"
        )
