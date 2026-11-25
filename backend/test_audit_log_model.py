
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.audit_log import AuditLog


def test_audit_log_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(AuditLog)
            )

            total_audit_logs = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - AUDIT LOG MODEL TEST")
            print("=" * 55)
            print("AuditLog model: SUCCESS")
            print(f"Total audit logs: {total_audit_logs}")
            print("=" * 55)

    except Exception as error:
        print("AuditLog model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_audit_log_model()
