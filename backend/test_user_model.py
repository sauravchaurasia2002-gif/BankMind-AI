
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.user import User


def test_user_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(User)
            )

            total_users = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - USER MODEL TEST")
            print("=" * 55)
            print("User model: SUCCESS")
            print(f"Total users: {total_users}")
            print("=" * 55)

    except Exception as error:
        print("User model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_user_model()
