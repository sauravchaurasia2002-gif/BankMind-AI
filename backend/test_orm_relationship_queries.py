
from sqlalchemy.orm import configure_mappers

from app.database.connection import SessionLocal

from app.models import (
    Branch,
    Customer,
    Account,
    Loan,
    AuditLog,
    User
)


def test_orm_relationships():

    print("=" * 65)
    print("BANKMIND AI - ACTUAL ORM RELATIONSHIP QUERY TEST")
    print("=" * 65)

    db = SessionLocal()

    try:
        configure_mappers()
        print("\n1. SQLAlchemy mapper configuration: SUCCESS")

        # 2. Branch -> Customers
        branch = db.query(Branch).first()

        if branch:
            print(
                "2. Branch -> Customers:",
                len(branch.customers),
                "customers"
            )

        # 3. Customer -> Branch
        customer = db.query(Customer).first()

        if customer:
            print(
                "3. Customer -> Branch:",
                customer.branch.branch_id if customer.branch else "No branch"
            )

        # 4. Customer -> Accounts
        if customer:
            print(
                "4. Customer -> Accounts:",
                len(customer.accounts),
                "accounts"
            )

        # 5. Account -> Customer
        account = db.query(Account).first()

        if account:
            print(
                "5. Account -> Customer:",
                f"{account.customer.first_name} {account.customer.last_name}"
                if account.customer else "No customer"
            )

        # 6. Customer -> Cards
        if customer:
            print(
                "6. Customer -> Cards:",
                len(customer.cards),
                "cards"
            )

        # 7. Account -> Cards
        if account:
            print(
                "7. Account -> Cards:",
                len(account.cards),
                "cards"
            )

        # 8. Account -> Outgoing Transactions
        if account:
            print(
                "8. Account -> Outgoing Transactions:",
                len(account.outgoing_transactions),
                "transactions"
            )

        # 9. Account -> Incoming Transactions
        if account:
            print(
                "9. Account -> Incoming Transactions:",
                len(account.incoming_transactions),
                "transactions"
            )

        # 10. Customer -> Loans
        if customer:
            print(
                "10. Customer -> Loans:",
                len(customer.loans),
                "loans"
            )

        # 11. Loan -> Customer
        loan = db.query(Loan).first()

        if loan:
            print(
                "11. Loan -> Customer:",
                f"{loan.customer.first_name} {loan.customer.last_name}"
                if loan.customer else "No customer"
            )

        # 12. Loan -> Repayments
        if loan:
            print(
                "12. Loan -> Repayments:",
                len(loan.repayments),
                "repayments"
            )

        # 13. Customer -> Beneficiaries
        if customer:
            print(
                "13. Customer -> Beneficiaries:",
                len(customer.beneficiaries),
                "beneficiaries"
            )

        # 14. Account -> Beneficiaries
        if account:
            print(
                "14. Account -> Beneficiaries:",
                len(account.beneficiaries),
                "beneficiaries"
            )

        # 15. Customer -> Notifications
        if customer:
            print(
                "15. Customer -> Notifications:",
                len(customer.notifications),
                "notifications"
            )

        # 16. User -> Notifications
        user = db.query(User).first()

        if user:
            print(
                "16. User -> Notifications:",
                len(user.notifications),
                "notifications"
            )

        # 17. User -> Audit Logs
        if user:
            print(
                "17. User -> Audit Logs:",
                len(user.audit_logs),
                "audit logs"
            )

        # 18. AuditLog -> User
        audit_log = db.query(AuditLog).first()

        if audit_log:
            print(
                "18. AuditLog -> User:",
                audit_log.user.full_name if audit_log.user else "No user"
            )

        # 19. User -> Approved Loans
        if user:
            print(
                "19. User -> Approved Loans:",
                len(user.approved_loans),
                "loans"
            )

        # 20. Loan -> Approved By Employee
        approved_loan = (
            db.query(Loan)
            .filter(Loan.approved_by_user_id.isnot(None))
            .first()
        )

        if approved_loan:
            print(
                "20. Loan -> Approved By Employee:",
                approved_loan.approved_by.full_name
                if approved_loan.approved_by
                else "Employee not found"
            )
        else:
            print(
                "20. Loan -> Approved By Employee:",
                "No approved loan record found"
            )

        print("\n" + "=" * 65)
        print("ACTUAL ORM RELATIONSHIP QUERY TEST: COMPLETED")
        print("=" * 65)

    except Exception as error:
        print("\nORM RELATIONSHIP TEST: FAILED")
        print("Error:", error)
        raise

    finally:
        db.close()
        print("\nDatabase session closed.")


if __name__ == "__main__":
    test_orm_relationships()
