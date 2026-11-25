from sqlalchemy.orm import relationship

from sqlalchemy import (
    Column,
    String,
    DateTime,
    Enum,
    ForeignKey,
    Index,
    Text,
    text
)
from sqlalchemy.dialects.mysql import BIGINT, JSON

from app.database.connection import Base


class AuditLog(Base):

    __tablename__ = "audit_logs"

    audit_log_id = Column(
        BIGINT(unsigned=True),
        primary_key=True,
        autoincrement=True
    )

    user_id = Column(
        BIGINT(unsigned=True),
        ForeignKey(
            "users.user_id",
            name="fk_audit_user",
            ondelete="RESTRICT",
            onupdate="RESTRICT"
        ),
        nullable=True
    )

    actor_type = Column(
        Enum("USER", "SYSTEM", "AI_AGENT"),
        nullable=False
    )

    actor_name = Column(
        String(100),
        nullable=True
    )

    action = Column(
        String(100),
        nullable=False
    )

    entity_type = Column(
        String(100),
        nullable=False
    )

    entity_id = Column(
        String(100),
        nullable=True
    )

    description = Column(
        String(500),
        nullable=True
    )

    old_values = Column(
        JSON,
        nullable=True
    )

    new_values = Column(
        JSON,
        nullable=True
    )

    ip_address = Column(
        String(45),
        nullable=True
    )

    user_agent = Column(
        String(500),
        nullable=True
    )

    request_id = Column(
        String(100),
        nullable=True
    )

    created_at = Column(
        DateTime,
        nullable=False,
        server_default=text("CURRENT_TIMESTAMP")
    )

    user = relationship(
        "User",
        back_populates="audit_logs"
    )

    __table_args__ = (
        Index("idx_audit_user_id", "user_id"),
        Index("idx_audit_actor_type", "actor_type"),
        Index("idx_audit_action", "action"),
        Index("idx_audit_entity", "entity_type", "entity_id"),
        Index("idx_audit_created_at", "created_at"),
        Index("idx_audit_request_id", "request_id"),
    )

    def __repr__(self):
        return (
            f"<AuditLog("
            f"audit_log_id={self.audit_log_id}, "
            f"actor_type='{self.actor_type}', "
            f"action='{self.action}', "
            f"entity_type='{self.entity_type}'"
            f")>"
        )
