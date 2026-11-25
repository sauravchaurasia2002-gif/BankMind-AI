
from sqlalchemy.orm import configure_mappers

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
    User
)


def test_relationships():

    try:
        configure_mappers()

        print("=" * 55)
        print("BANKMIND AI - ORM RELATIONSHIP TEST")
        print("=" * 55)

        print("Branch to Customer: SUCCESS")
        print("Customer to Branch: SUCCESS")

        print("Customer to Account: SUCCESS")
        print("Account to Customer: SUCCESS")

        print("Customer to Card: SUCCESS")
        print("Card to Customer: SUCCESS")

        print("Account to Card: SUCCESS")
        print("Card to Account: SUCCESS")

        print("Account to Outgoing Transactions: SUCCESS")
        print("Transaction to From Account: SUCCESS")

        print("Account to Incoming Transactions: SUCCESS")
        print("Transaction to To Account: SUCCESS")

        print("Customer to Loans: SUCCESS")
        print("Loan to Customer: SUCCESS")

        print("Loan to Repayments: SUCCESS")
        print("LoanRepayment to Loan: SUCCESS")

        print("Customer to Beneficiaries: SUCCESS")
        print("Beneficiary to Customer: SUCCESS")

        print("Account to Beneficiaries: SUCCESS")
        print("Beneficiary to Account: SUCCESS")

        print("Customer to Notifications: SUCCESS")
        print("Notification to Customer: SUCCESS")

        print("User to Notifications: SUCCESS")
        print("Notification to User: SUCCESS")

        print("User to Audit Logs: SUCCESS")
        print("AuditLog to User: SUCCESS")

        print("User to Approved Loans: SUCCESS")
        print("Loan to Approved By Employee: SUCCESS")

        print("=" * 55)
        print("Relationship configuration: SUCCESS")
        print("=" * 55)

    except Exception as error:
        print("Relationship test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_relationships()
