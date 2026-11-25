
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.transaction import Transaction


def test_transaction_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Transaction)
            )

            total_transactions = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - TRANSACTION MODEL TEST")
            print("=" * 55)
            print("Transaction model: SUCCESS")
            print(f"Total transactions: {total_transactions}")
            print("=" * 55)

    except Exception as error:
        print("Transaction model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_transaction_model()
