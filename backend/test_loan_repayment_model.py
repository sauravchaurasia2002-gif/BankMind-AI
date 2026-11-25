
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.loan_repayment import LoanRepayment


def test_loan_repayment_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(LoanRepayment)
            )

            total_repayments = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - LOAN REPAYMENT MODEL TEST")
            print("=" * 55)
            print("Loan Repayment model: SUCCESS")
            print(f"Total repayments: {total_repayments}")
            print("=" * 55)

    except Exception as error:
        print("Loan Repayment model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_loan_repayment_model()
