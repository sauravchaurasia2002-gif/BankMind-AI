
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.beneficiary import Beneficiary


def test_beneficiary_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Beneficiary)
            )

            total_beneficiaries = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - BENEFICIARY MODEL TEST")
            print("=" * 55)
            print("Beneficiary model: SUCCESS")
            print(f"Total beneficiaries: {total_beneficiaries}")
            print("=" * 55)

    except Exception as error:
        print("Beneficiary model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_beneficiary_model()
