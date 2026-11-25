
from sqlalchemy import text

from app.database.connection import engine


def test_database_connection():

    try:
        with engine.connect() as connection:

            result = connection.execute(
                text("SELECT DATABASE(), VERSION()")
            )

            database_name, mysql_version = result.fetchone()

            print("=" * 55)
            print("BANKMIND AI - DATABASE CONNECTION TEST")
            print("=" * 55)

            print("Database connection: SUCCESS")
            print(f"Database name: {database_name}")
            print(f"MySQL version: {mysql_version}")

            print("=" * 55)

    except Exception as error:

        print("Database connection: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_database_connection()
