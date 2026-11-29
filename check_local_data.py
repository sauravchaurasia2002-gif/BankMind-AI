
import sys

sys.path.insert(0, "backend")

from app.database.connection import engine
from sqlalchemy import text

tables = [
    "branches",
    "customers",
    "users",
    "accounts",
    "cards",
    "transactions",
    "loans",
    "loan_repayments",
    "beneficiaries",
    "notifications",
    "audit_logs",
]

print("\nBankMind AI - Local MySQL Record Counts")
print("-" * 45)

with engine.connect() as connection:
    for table in tables:
        query = text(f"SELECT COUNT(*) FROM `{table}`")
        count = connection.execute(query).scalar()
        print(f"{table:<20}: {count}")

print("-" * 45)
print("Record count check completed.")
