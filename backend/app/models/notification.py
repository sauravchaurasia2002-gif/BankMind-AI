from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    Text,
    DateTime,
    Enum,
    ForeignKey,
    Index,
    text
)
from sqlalchemy.dialects.mysql import BIGINT, JSON

from app.database.connection import Base


class Notification(Base):

    __tablename__ = "notifications"

    notification_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    customer_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "customers.customer_id",
            name="fk_notifications_customer",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    user_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "users.user_id",
            name="fk_notifications_user",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    notification_type = Column(
        Enum(
            "TRANSACTION",
            "LOAN",
            "EMI",
            "ACCOUNT",
            "SECURITY",
            "AI_INSIGHT",
            "SYSTEM"
        ),
        nullable=False
    )

    title = Column(
        String(200),
        nullable=False
    )

    message = Column(
        Text,
        nullable=False
    )

    priority = Column(
        Enum("LOW", "MEDIUM", "HIGH", "URGENT"),
        nullable=False,
        server_default=text("'MEDIUM'")
    )

    channel = Column(
        Enum("IN_APP", "EMAIL", "SMS", "PUSH"),
        nullable=False,
        server_default=text("'IN_APP'")
    )

    notification_status = Column(
        Enum(
            "PENDING",
            "SENT",
            "READ",
            "FAILED",
            "CANCELLED"
        ),
        nullable=False,
        server_default=text("'PENDING'")
    )

    related_entity_type = Column(
        String(100),
        nullable=True
    )

    related_entity_id = Column(
        String(100),
        nullable=True
    )

    notification_metadata = Column(
        "metadata",
        JSON,
        nullable=True
    )

    scheduled_at = Column(
        DateTime,
        nullable=True
    )

    sent_at = Column(
        DateTime,
        nullable=True
    )

    read_at = Column(
        DateTime,
        nullable=True
    )

    created_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    customer = relationship(
        "Customer",
        back_populates="notifications"
    )

    user = relationship(
        "User",
        back_populates="notifications"
    )

    __table_args__ = (
        Index(
            "idx_notifications_customer_id",
            "customer_id"
        ),
        Index(
            "idx_notifications_user_id",
            "user_id"
        ),
        Index(
            "idx_notifications_type",
            "notification_type"
        ),
        Index(
            "idx_notifications_status",
            "notification_status"
        ),
        Index(
            "idx_notifications_priority",
            "priority"
        ),
        Index(
            "idx_notifications_created_at",
            "created_at"
        ),
    )

    def __repr__(self):
        return (
            f"<Notification("
            f"notification_id={self.notification_id}, "
            f"notification_type='{self.notification_type}', "
            f"title='{self.title}', "
            f"notification_status='{self.notification_status}'"
            f")>"
        )
