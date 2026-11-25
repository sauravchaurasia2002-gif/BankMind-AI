
"""
BankMind AI - Synthetic Transaction Data Generator

Purpose:
    Generate 500 synthetic banking transactions
    using existing account records.

Important:
    - Uses existing account IDs.
    - Follows actual MySQL ENUM values.
    - Follows database CHECK constraints.
    - Generates positive transaction amounts.
    - Does not generate self-transfers.
"""

import random
from datetime import datetime, timedelta
from pathlib import Path


# ============================================================
# 1. CONFIGURATION
# ============================================================

TOTAL_ACCOUNTS = 150
TOTAL_TRANSACTIONS = 500

random.seed(42)

OUTPUT_FILE = Path(__file__).with_name(
    "seed_transactions.sql"
)


# ============================================================
# 2. TRANSACTION TYPES
# ============================================================

TRANSACTION_TYPES = [
    "DEPOSIT",
    "WITHDRAWAL",
    "TRANSFER",
    "INTEREST",
    "FEE",
    "LOAN_DISBURSEMENT",
    "LOAN_REPAYMENT"
]


# ============================================================
# 3. TRANSACTION STATUSES
# ============================================================

TRANSACTION_STATUSES = [
    "PENDING",
    "COMPLETED",
    "FAILED",
    "REVERSED"
]

STATUS_WEIGHTS = [5, 85, 7, 3]


# ============================================================
# 4. TRANSACTION CHANNELS
# ============================================================

TRANSACTION_CHANNELS = [
    "BRANCH",
    "ATM",
    "ONLINE",
    "MOBILE",
    "UPI",
    "NEFT",
    "RTGS",
    "IMPS",
    "SYSTEM"
]


# ============================================================
# 5. TRANSACTION AMOUNT CONFIGURATION
# ============================================================

MIN_TRANSACTION_AMOUNT = 100

MAX_TRANSACTION_AMOUNT = 500000


# ============================================================
# 6. DATE CONFIGURATION
# ============================================================

TRANSACTION_HISTORY_DAYS = 730


# ============================================================
# 7. GENERATE TRANSACTION REFERENCE
# ============================================================

def generate_transaction_reference(index):
    """
    Generate a unique synthetic transaction reference.

    Example:
        BM20261122000001
        BM20261122000002
    """

    today = datetime.now().strftime("%Y%m%d")

    return f"BM{today}{index:06d}"


# ============================================================
# 8. GENERATE TRANSACTION AMOUNTS
# ============================================================

TRANSACTION_AMOUNT_RANGES = {

    "DEPOSIT": (500, 200000),

    "WITHDRAWAL": (100, 50000),

    "TRANSFER": (500, 300000),

    "INTEREST": (10, 5000),

    "FEE": (10, 1000),

    "LOAN_DISBURSEMENT": (10000, 500000),

    "LOAN_REPAYMENT": (500, 50000)
}


def generate_transaction_amount(transaction_type):
    """
    Generate a realistic positive transaction amount.

    Every amount must satisfy:
        amount > 0
    """

    minimum, maximum = TRANSACTION_AMOUNT_RANGES[
        transaction_type
    ]

    amount = round(
        random.uniform(minimum, maximum),
        2
    )

    return amount


# ============================================================
# 9. GENERATE TRANSACTION DATES
# ============================================================

def generate_transaction_date():
    """
    Generate a random transaction date
    within the previous 730 days.

    Future transaction dates are not generated.
    """

    current_datetime = datetime.now()

    random_days = random.randint(
        0,
        TRANSACTION_HISTORY_DAYS
    )

    random_seconds = random.randint(
        0,
        86399
    )

    transaction_date = (
        current_datetime
        - timedelta(
            days=random_days,
            seconds=random_seconds
        )
    )

    return transaction_date


# ============================================================
# 10. SELECT VALID ACCOUNT REFERENCES
# ============================================================

def generate_account_offsets(transaction_type):
    """
    Generate account positions according to
    transaction type and database constraints.

    Returns:
        from_offset, to_offset

    None represents SQL NULL.
    """

    if transaction_type in [
        "DEPOSIT",
        "INTEREST",
        "LOAN_DISBURSEMENT"
    ]:

        from_offset = None

        to_offset = random.randrange(
            TOTAL_ACCOUNTS
        )

    elif transaction_type in [
        "WITHDRAWAL",
        "FEE",
        "LOAN_REPAYMENT"
    ]:

        from_offset = random.randrange(
            TOTAL_ACCOUNTS
        )

        to_offset = None

    elif transaction_type == "TRANSFER":

        # Select two different accounts.
        from_offset, to_offset = random.sample(
            range(TOTAL_ACCOUNTS),
            2
        )

    else:
        raise ValueError(
            f"Unsupported transaction type: {transaction_type}"
        )

    return from_offset, to_offset


# ============================================================
# 11. GENERATE TRANSACTION DESCRIPTIONS
# ============================================================

TRANSACTION_DESCRIPTIONS = {

    "DEPOSIT": [
        "Cash deposited at bank branch",
        "Customer cash deposit",
        "Cheque deposit",
        "Account funding"
    ],

    "WITHDRAWAL": [
        "Cash withdrawal",
        "ATM cash withdrawal",
        "Branch cash withdrawal"
    ],

    "TRANSFER": [
        "Account to account transfer",
        "Online fund transfer",
        "Mobile banking transfer",
        "UPI fund transfer"
    ],

    "INTEREST": [
        "Savings account interest credited",
        "Quarterly interest payment",
        "Monthly interest credit"
    ],

    "FEE": [
        "Account maintenance charges",
        "Bank service charges",
        "Transaction processing fee"
    ],

    "LOAN_DISBURSEMENT": [
        "Personal loan amount disbursed",
        "Home loan amount disbursed",
        "Business loan disbursement"
    ],

    "LOAN_REPAYMENT": [
        "Monthly loan installment",
        "Loan repayment received",
        "EMI payment"
    ]
}


def generate_transaction_description(transaction_type):

    return random.choice(
        TRANSACTION_DESCRIPTIONS[transaction_type]
    )


# ============================================================
# 12. GENERATE ALL TRANSACTIONS
# ============================================================

def generate_transactions():

    transactions = []

    for index in range(1, TOTAL_TRANSACTIONS + 1):

        # Generate transaction type
        transaction_type = random.choice(
            TRANSACTION_TYPES
        )

        # Generate transaction reference
        transaction_reference = (
            generate_transaction_reference(index)
        )

        # Generate transaction amount
        amount = generate_transaction_amount(
            transaction_type
        )

        # Generate transaction status
        transaction_status = random.choices(
            TRANSACTION_STATUSES,
            weights=STATUS_WEIGHTS,
            k=1
        )[0]

        # Generate transaction channel
        transaction_channel = random.choice(
            TRANSACTION_CHANNELS
        )

        # Generate transaction date
        transaction_at = generate_transaction_date()

        # Generate valid account positions
        from_offset, to_offset = (
            generate_account_offsets(transaction_type)
        )

        # Generate transaction description
        description = generate_transaction_description(
            transaction_type
        )

        transaction = {
            "transaction_reference": transaction_reference,
            "transaction_type": transaction_type,
            "amount": amount,
            "transaction_status": transaction_status,
            "transaction_channel": transaction_channel,
            "transaction_at": transaction_at,
            "from_offset": from_offset,
            "to_offset": to_offset,
            "description": description
        }

        transactions.append(transaction)

    return transactions


# ============================================================
# 13. SQL HELPER FUNCTIONS
# ============================================================

def sql_value(value):
    """
    Convert Python values into valid SQL values.
    """

    if value is None:
        return "NULL"

    if isinstance(value, str):
        escaped_value = value.replace("\\", "\\\\")
        escaped_value = escaped_value.replace("'", "''")
        return f"'{escaped_value}'"

    return str(value)


def format_transaction_datetime(value):
    """
    Convert Python datetime into MySQL datetime format.
    """

    return value.strftime("%Y-%m-%d %H:%M:%S")


# ============================================================
# 14. GENERATE MYSQL INSERT STATEMENTS
# ============================================================

def generate_sql(transactions):

    sql_lines = [
        "-- BankMind AI Transaction Seed Data",
        "-- 500 Synthetic Transactions",
        "",
        "USE bankmind_ai;",
        "",
        "START TRANSACTION;",
        ""
    ]

    for transaction in transactions:

        # Convert account positions into SQL subqueries.
        if transaction["from_offset"] is None:
            from_account_sql = "NULL"
        else:
            from_account_sql = f"""
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET {transaction["from_offset"]}
)
"""

        if transaction["to_offset"] is None:
            to_account_sql = "NULL"
        else:
            to_account_sql = f"""
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET {transaction["to_offset"]}
)
"""

        transaction_datetime = format_transaction_datetime(
            transaction["transaction_at"]
        )

        description = sql_value(
            transaction["description"]
        )

        sql = f"""
INSERT INTO transactions (
    from_account_id,
    to_account_id,
    transaction_reference,
    transaction_type,
    amount,
    currency_code,
    transaction_status,
    transaction_channel,
    description,
    transaction_at
)
VALUES (
    {from_account_sql},
    {to_account_sql},
    '{transaction["transaction_reference"]}',
    '{transaction["transaction_type"]}',
    {transaction["amount"]:.2f},
    'INR',
    '{transaction["transaction_status"]}',
    '{transaction["transaction_channel"]}',
    {description},
    '{transaction_datetime}'
);
"""

        sql_lines.append(sql)

    sql_lines.append("")
    sql_lines.append("COMMIT;")

    return "\n".join(sql_lines)


# ============================================================
# 15. SAVE SQL FILE
# ============================================================

def save_sql_file(sql_content):

    OUTPUT_FILE.write_text(
        sql_content,
        encoding="utf-8"
    )

    print("\nTransaction SQL file generated successfully!")
    print(f"Output file: {OUTPUT_FILE}")
    print(f"Target transactions: {TOTAL_TRANSACTIONS}")


# ============================================================
# 16. MAIN EXECUTION
# ============================================================

def main():

    print("=" * 65)
    print("BANKMIND AI - TRANSACTION DATA GENERATOR")
    print("=" * 65)

    print("\nGenerating synthetic transactions...")

    transactions = generate_transactions()

    print(f"Generated transactions: {len(transactions)}")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(transactions)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)
    print("TRANSACTION GENERATION COMPLETED")
    print("=" * 65)


if __name__ == "__main__":
    main()
