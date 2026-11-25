
from app.database.connection import engine
from app.models.customer import Customer

print("=" * 55)
print("BANKMIND AI - CUSTOMER MODEL TEST")
print("=" * 55)

try:
    with engine.connect() as connection:

        total_customers = connection.query if False else None

        from sqlalchemy import select, func

        result = connection.execute(
            select(func.count()).select_from(Customer)
        )

        count = result.scalar_one()

        print("Customer model: SUCCESS")
        print(f"Total customers: {count}")

except Exception as error:
    print("Customer model test: FAILED")
    print(f"Error: {error}")

print("=" * 55)
