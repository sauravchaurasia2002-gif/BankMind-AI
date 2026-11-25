
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.notification import Notification


def test_notification_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Notification)
            )

            total_notifications = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - NOTIFICATION MODEL TEST")
            print("=" * 55)
            print("Notification model: SUCCESS")
            print(f"Total notifications: {total_notifications}")
            print("=" * 55)

    except Exception as error:
        print("Notification model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_notification_model()
