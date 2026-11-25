
"""
BankMind AI - Synthetic Card Data Generator

Purpose:
    Generate 150 synthetic banking card records and save them
    as SQL INSERT statements.

Important:
    - Uses existing accounts and their actual customer relationships.
    - Generates masked card numbers only.
    - Does not generate real payment card credentials.
    - Avoids inserting another card for an account that
      already has one.
"""

import random
from datetime import date, datetime, time, timedelta
from pathlib import Path


# ============================================================
# 1. CONFIGURATION
# ============================================================

TOTAL_CARDS = 150

# Use a fixed seed so the generated synthetic data is
# reproducible when the script is executed again.
random.seed(42)

# Store the SQL file in the same directory as this Python file.
OUTPUT_FILE = Path(__file__).with_name("seed_cards.sql")


# ============================================================
# 2. CARD CONFIGURATION
# ============================================================

CARD_TYPES = ["DEBIT", "CREDIT"]

CARD_NETWORKS = [
    "VISA",
    "MASTERCARD",
    "RUPAY"
]

CARD_STATUSES = [
    "ACTIVE",
    "BLOCKED",
    "EXPIRED",
    "CANCELLED",
    "INACTIVE"
]

# Weighted status distribution.
STATUS_WEIGHTS = [70, 8, 7, 5, 10]


# ============================================================
# 3. GENERATE MASKED CARD NUMBERS
# ============================================================

def generate_card_number(last_four):
    """
    Generate a masked card number.

    Only the last four digits are visible.
    No real card number or CVV is generated.
    """

    return f"****-****-****-{last_four:04d}"


# ============================================================
# 4. GENERATE CARD DATES
# ============================================================

def generate_card_dates(card_status):
    """
    Generate issue and expiry dates.

    EXPIRED cards receive an expiry date in the past.
    Other statuses receive a future expiry date.
    """

    today = date.today()

    if card_status == "EXPIRED":

        expiry_date = today - timedelta(
            days=random.randint(1, 365)
        )

        issue_date = expiry_date - timedelta(
            days=random.randint(1095, 1825)
        )

    else:

        issue_date = today - timedelta(
            days=random.randint(180, 1500)
        )

        expiry_date = today + timedelta(
            days=random.randint(365, 1825)
        )

    return issue_date, expiry_date


# ============================================================
# 5. GENERATE CREDIT INFORMATION
# ============================================================


def generate_credit_details(card_type):
    """
    Generate credit limit and available credit.

    DEBIT cards must have NULL credit values.
    CREDIT cards must have valid positive credit limits.
    """

    if card_type == "DEBIT":
        credit_limit = None
        available_credit = None

    else:  # CREDIT
        credit_limit = round(
            random.uniform(50000, 500000), 2
        )

        available_credit = round(
            random.uniform(0, credit_limit), 2
        )

    return credit_limit, available_credit

    """
    Generate credit limit and available credit.

    Debit cards receive zero credit values.
    Credit cards receive a realistic synthetic limit.
    """

    if card_type == "DEBIT":

        credit_limit = 0.00
        available_credit = 0.00

    else:

        credit_limit = round(
            random.uniform(50000, 500000), 2
        )

        available_credit = round(
            random.uniform(0, credit_limit), 2
        )

    return credit_limit, available_credit


# ============================================================
# 6. GENERATE SQL INSERT STATEMENT
# ============================================================

def generate_insert_statement(
    account_offset,
    card_number,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
):
    """
    Generate one INSERT statement.

    Customer ID and account ID are obtained directly
    from the same existing accounts table row.

    This guarantees that the card belongs to the
    correct customer.
    """

    credit_limit_sql = (
        "NULL" if credit_limit is None
        else f"{credit_limit:.2f}"
    )

    available_credit_sql = (
        "NULL" if available_credit is None
        else f"{available_credit:.2f}"
    )

    return f"""
INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '{card_number}',
    '{card_type}',
    '{card_network}',
    '{card_status}',
    '{issue_date}',
    '{expiry_date}',
    {credit_limit_sql},
    {available_credit_sql},
    '{created_at}',
    '{updated_at}'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET {account_offset}
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);
"""


# ============================================================
# 7. GENERATE ALL CARD RECORDS
# ============================================================

def generate_cards():

    sql_statements = []

    # Generate 150 unique masked card suffixes.
    card_suffixes = random.sample(
        range(10000),
        TOTAL_CARDS
    )

    today = date.today()

    for index in range(TOTAL_CARDS):

        # Generate card type.
        card_type = random.choices(
            CARD_TYPES,
            weights=[70, 30],
            k=1
        )[0]

        # Generate card network.
        card_network = random.choice(CARD_NETWORKS)

        # Generate card status.
        card_status = random.choices(
            CARD_STATUSES,
            weights=STATUS_WEIGHTS,
            k=1
        )[0]

        # Generate masked card number.
        card_number = generate_card_number(
            card_suffixes[index]
        )

        # Generate issue and expiry dates.
        issue_date, expiry_date = generate_card_dates(
            card_status
        )

        # Generate credit information.
        credit_limit, available_credit = (
            generate_credit_details(card_type)
        )

        # Generate timestamps.
        created_at = datetime.combine(
            issue_date,
            time(
                random.randint(0, 23),
                random.randint(0, 59),
                random.randint(0, 59)
            )
        )

        updated_at = datetime.combine(
            today,
            time(12, 0, 0)
        )

        # Generate SQL statement.
        sql = generate_insert_statement(
            account_offset=index,
            card_number=card_number,
            card_type=card_type,
            card_network=card_network,
            card_status=card_status,
            issue_date=issue_date,
            expiry_date=expiry_date,
            credit_limit=credit_limit,
            available_credit=available_credit,
            created_at=created_at,
            updated_at=updated_at
        )

        sql_statements.append(sql)

    return sql_statements


# ============================================================
# 8. SAVE SQL FILE
# ============================================================

def save_sql_file(sql_statements):

    sql_content = """
-- ==========================================================
-- BankMind AI: Synthetic Card Seed Data
-- Generated using Python
-- ==========================================================

USE bankmind_ai;

START TRANSACTION;

"""

    sql_content += "\n".join(sql_statements)

    sql_content += """

COMMIT;

-- ==========================================================
-- CARD DATA GENERATION COMPLETED
-- ==========================================================
"""

    OUTPUT_FILE.write_text(
        sql_content,
        encoding="utf-8"
    )

    print(f"SQL File: {OUTPUT_FILE}")
    print(f"Total card statements generated: {len(sql_statements)}")


# ============================================================
# 9. MAIN FUNCTION
# ============================================================

def main():

    print("=" * 65)
    print("BANKMIND AI - CARD DATA GENERATION")
    print("=" * 65)

    sql_statements = generate_cards()

    save_sql_file(sql_statements)

    print("=" * 65)
    print("CARD DATA GENERATION COMPLETED")
    print("=" * 65)


# ============================================================
# 10. PROGRAM ENTRY POINT
# ============================================================

if __name__ == "__main__":
    main()
