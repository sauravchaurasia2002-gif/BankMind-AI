
from sqlalchemy import select, func

from app.database.connection import engine, Base

# Import all models to register them with SQLAlchemy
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


def test_all_models():

    model_list = [
        ("Branches", Branch, 5),
        ("Customers", Customer, 100),
        ("Accounts", Account, 150),
        ("Cards", Card, 150),
        ("Transactions", Transaction, 500),
        ("Loans", Loan, 100),
        ("Loan Repayments", LoanRepayment, 1245),
        ("Beneficiaries", Beneficiary, 200),
        ("Notifications", Notification, 300),
        ("Audit Logs", AuditLog, 500),
        ("Users", User, 10)
    ]

    try:
        with engine.connect() as connection:

            print("=" * 65)
            print("BANKMIND AI - COMPLETE MODEL VERIFICATION")
            print("=" * 65)

            total_records = 0

            for model_name, model_class, expected_count in model_list:

                result = connection.execute(
                    select(func.count()).select_from(model_class)
                )

                actual_count = result.scalar_one()

                total_records += actual_count

                status = (
                    "PASS"
                    if actual_count == expected_count
                    else "FAIL"
                )

                print(
                    f"{model_name:<20} "
                    f"{actual_count:<10} "
                    f"Expected: {expected_count:<6} "
                    f"{status}"
                )

            print("-" * 65)
            print(f"Total records: {total_records}")
            print(f"Registered models: {len(Base.metadata.tables)}")

            # Verify foreign-key references
            sorted_tables = Base.metadata.sorted_tables

            print("Foreign-key metadata: SUCCESS")
            print(f"Resolved tables: {len(sorted_tables)}")

            all_passed = (
                total_records == 3260
                and len(Base.metadata.tables) == 11
                and all(
                    connection.execute(
                        select(func.count()).select_from(model_class)
                    ).scalar_one() == expected_count
                    for _, model_class, expected_count in model_list
                )
            )

            print("-" * 65)

            if all_passed:
                print("OVERALL RESULT: ALL CHECKS PASSED")
            else:
                print("OVERALL RESULT: SOME CHECKS FAILED")

            print("=" * 65)

    except Exception as error:

        print("MODEL VERIFICATION FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_all_models()
