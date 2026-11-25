
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.loan import Loan


def test_loan_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Loan)
            )

            total_loans = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - LOAN MODEL TEST")
            print("=" * 55)
            print("Loan model: SUCCESS")
            print(f"Total loans: {total_loans}")
            print("=" * 55)

    except Exception as error:
        print("Loan model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_loan_model()
