
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.branch import Branch


def test_branch_model():

    try:

        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Branch)
            )

            total_branches = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - BRANCH MODEL TEST")
            print("=" * 55)

            print("Branch model: SUCCESS")
            print(f"Total branches: {total_branches}")

            print("=" * 55)

    except Exception as error:

        print("Branch model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_branch_model()
