
"""
BankMind AI - Synthetic Bank Account Generator

Purpose:
Generate 150 realistic bank accounts for existing customers
and create a MySQL seed script.

Output:
database/seed/seed_accounts.sql
"""

import random
from datetime import datetime, timedelta
from pathlib import Path


# ============================================================
# 1. CONFIGURATION
# ============================================================

DATABASE_NAME = "bankmind_ai"
TOTAL_ACCOUNTS = 150

# Existing customer IDs (verified in MySQL)
CUSTOMER_IDS = list(range(1, 101))

# Bank account types (must match MySQL ENUM)
ACCOUNT_TYPES = [
    "SAVINGS",
    "CURRENT",
    "SALARY",
    "FIXED_DEPOSIT"
]

# Bank account statuses (must match MySQL ENUM)
ACCOUNT_STATUSES = [
    "ACTIVE",
    "DORMANT",
    "FROZEN",
    "CLOSED"
]

CURRENCY_CODE = "INR"

random.seed(42)


# ============================================================
# 2. GENERATE UNIQUE ACCOUNT NUMBERS
# ============================================================

def generate_account_number(existing_numbers):

    while True:
        account_number = str(random.randint(
            100000000000,
            999999999999
        ))

        if account_number not in existing_numbers:
            existing_numbers.add(account_number)
            return account_number


# ============================================================
# 3. GENERATE REALISTIC ACCOUNT DATA
# ============================================================

def generate_account_data():

    existing_numbers = set()
    account_records = []

    for account_index in range(TOTAL_ACCOUNTS):

        # Select an existing customer
        customer_id = random.choice(CUSTOMER_IDS)

        # Generate unique account number
        account_number = generate_account_number(
            existing_numbers
        )

        # Select account type
        account_type = random.choice(ACCOUNT_TYPES)

        # Select account status
        account_status = random.choices(
            ACCOUNT_STATUSES,
            weights=[75, 15, 5, 5],
            k=1
        )[0]

        # Generate account opening date
        days_ago = random.randint(30, 2000)

        opened_at = datetime.now() - timedelta(
            days=days_ago
        )

        # Generate account balance
        if account_status == "CLOSED":
            balance = 0.00
        else:
            balance = round(
                random.uniform(1000, 1000000),
                2
            )

        available_balance = balance
        ledger_balance = balance

        # Closed accounts must have a closing date
        if account_status == "CLOSED":
            closed_at = opened_at + timedelta(
                days=random.randint(1, 30)
            )
        else:
            closed_at = None

        created_at = opened_at
        updated_at = datetime.now()

        account_records.append({
            "customer_id": customer_id,
            "account_number": account_number,
            "account_type": account_type,
            "currency_code": CURRENCY_CODE,
            "available_balance": available_balance,
            "ledger_balance": ledger_balance,
            "account_status": account_status,
            "opened_at": opened_at,
            "closed_at": closed_at,
            "created_at": created_at,
            "updated_at": updated_at
        })

    return account_records


# ============================================================
# 4. GENERATE MYSQL INSERT STATEMENTS
# ============================================================

def generate_sql(account_records):

    sql_lines = [
        "-- BankMind AI: Synthetic bank account data",
        "-- Generated using Python",
        "",
        f"USE {DATABASE_NAME};",
        "",
        "START TRANSACTION;",
        ""
    ]

    for account in account_records:

        def format_datetime(value):
            if value is None:
                return "NULL"

            return f"'{value.strftime('%Y-%m-%d %H:%M:%S')}'"

        sql = f"""
INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '{account["account_number"]}',
    '{account["account_type"]}',
    '{account["currency_code"]}',
    {account["available_balance"]:.2f},
    {account["ledger_balance"]:.2f},
    '{account["account_status"]}',
    {format_datetime(account["opened_at"])},
    {format_datetime(account["closed_at"])},
    {format_datetime(account["created_at"])},
    {format_datetime(account["updated_at"])}
FROM customers c
WHERE c.customer_id = {account["customer_id"]};
"""

        sql_lines.append(sql)

    sql_lines.append("COMMIT;")

    return "\n".join(sql_lines)


# ============================================================
# 5. SAVE SQL FILE
# ============================================================

def save_sql_file(sql_content):

    output_path = Path(__file__).with_name(
        "seed_accounts.sql"
    )

    with open(output_path, "w", encoding="utf-8") as file:
        file.write(sql_content)

    print(f"\nSQL File: {output_path}")


# ============================================================
# 6. MAIN EXECUTION
# ============================================================

def main():

    print("=" * 65)
    print("BANKMIND AI - ACCOUNT DATA GENERATION")
    print("=" * 65)

    print("\nGenerating synthetic bank accounts...")

    accounts = generate_account_data()

    print(f"Total accounts generated: {len(accounts)}")

    sql_content = generate_sql(accounts)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)
    print("ACCOUNT DATA GENERATION COMPLETED")
    print("=" * 65)


if __name__ == "__main__":
    main()
