
from sqlalchemy import select, func

from app.database.connection import engine
from app.models.card import Card


def test_card_model():
    try:
        with engine.connect() as connection:

            result = connection.execute(
                select(func.count()).select_from(Card)
            )

            total_cards = result.scalar_one()

            print("=" * 55)
            print("BANKMIND AI - CARD MODEL TEST")
            print("=" * 55)
            print("Card model: SUCCESS")
            print(f"Total cards: {total_cards}")
            print("=" * 55)

    except Exception as error:
        print("Card model test: FAILED")
        print(f"Error: {error}")


if __name__ == "__main__":
    test_card_model()
