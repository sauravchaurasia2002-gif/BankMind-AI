
from app.database.connection import engine, Base

# Import all models so SQLAlchemy registers their tables
from app.models import (
    Branch,
    Customer,
    Account,
    Card,
    Transaction,
    Loan,
    LoanRepayment,
    Beneficiary,
    Notification,
    AuditLog,
    User
)


def initialize_database():
    """
    Create all registered database tables if they do not exist.
    Existing tables and their data are preserved.
    """

    print("Initializing BankMind AI database...")

    Base.metadata.create_all(bind=engine)

    print("Database tables initialized successfully.")
    print(f"Total registered tables: {len(Base.metadata.tables)}")


if __name__ == "__main__":
    initialize_database()
