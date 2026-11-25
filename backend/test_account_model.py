
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.account import Account


def test_account_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Account)
            )

            total_accounts = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - ACCOUNT MODEL TEST")
            print("=" * 55)
            print("Account model: SUCCESS")
            print(f"Total accounts: {total_accounts}")
            print("=" * 55)

    except Exception as error:
        print("Account model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_account_model()
