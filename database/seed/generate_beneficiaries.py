
import random
from pathlib import Path

# ============================================================
# BANKMIND AI - BENEFICIARY DATA GENERATOR
# ============================================================

TOTAL_BENEFICIARIES = 200
TOTAL_CUSTOMERS = 100
TOTAL_ACCOUNTS = 150

INTERNAL_BENEFICIARIES = 100
EXTERNAL_BENEFICIARIES = 100

random.seed(42)

OUTPUT_FILE = Path(__file__).with_name("seed_beneficiaries.sql")

# ============================================================
# BENEFICIARY CONFIGURATION
# ============================================================

BENEFICIARY_TYPES = ["INTERNAL", "EXTERNAL"]

BENEFICIARY_STATUSES = ["ACTIVE", "INACTIVE"]
BENEFICIARY_STATUS_WEIGHTS = [85, 15]

ACCOUNT_TYPES = ["SAVINGS", "CURRENT"]

# ============================================================
# SYNTHETIC BENEFICIARY NAMES
# ============================================================

FIRST_NAMES = [
    "Aarav", "Aditya", "Akash", "Amit", "Ananya",
    "Anjali", "Arjun", "Deepak", "Divya", "Isha",
    "Karan", "Kavita", "Neha", "Nikhil", "Pooja",
    "Rahul", "Riya", "Rohan", "Sneha", "Vikram",
    "Priya", "Sanjay", "Meera", "Varun", "Aakash"
]

LAST_NAMES = [
    "Sharma", "Verma", "Gupta", "Singh", "Kumar",
    "Patel", "Shah", "Mishra", "Joshi", "Reddy",
    "Das", "Mehta", "Malhotra", "Rao", "Nair"
]

BANK_NAMES = [
    "State Bank of India",
    "HDFC Bank",
    "ICICI Bank",
    "Axis Bank",
    "Punjab National Bank",
    "Bank of Baroda",
    "Canara Bank",
    "Union Bank of India",
    "Kotak Mahindra Bank",
    "IndusInd Bank"
]

# Four alphabetic characters followed by zero and six
# alphanumeric characters, matching the usual IFSC format.
IFSC_PREFIXES = [
    "SBIN", "HDFC", "ICIC", "UTIB", "PUNB",
    "BARB", "CNRB", "UBIN", "KKBK", "INDB"
]

# ============================================================
# BENEFICIARY GENERATION FUNCTIONS
# ============================================================

def generate_beneficiary_name():
    first_name = random.choice(FIRST_NAMES)
    last_name = random.choice(LAST_NAMES)

    return f"{first_name} {last_name}"


def generate_nickname(name, index):
    nickname_options = [
        "Family",
        "Friend",
        "Office",
        "Personal",
        "Business",
        "Savings"
    ]

    return random.choice(nickname_options) + f" {index:03d}"


def generate_external_account_number(index):
    """
    Generate a synthetic 16-digit external account number.
    """

    return f"900000000000{index:04d}"


def generate_ifsc_code():
    """
    Generate an 11-character synthetic IFSC-format code.
    """

    prefix = random.choice(IFSC_PREFIXES)

    suffix = "".join(
        random.choices("0123456789", k=6)
    )

    return prefix + "0" + suffix


def generate_internal_beneficiary(index):
    return {
        "beneficiary_type": "INTERNAL",
        "beneficiary_name": generate_beneficiary_name(),
        "nickname": generate_nickname(
            generate_beneficiary_name(), index
        ),
        "beneficiary_account_number": None,
        "bank_name": None,
        "ifsc_code": None,
        "account_type": random.choice(ACCOUNT_TYPES),
        "beneficiary_status": random.choices(
            BENEFICIARY_STATUSES,
            weights=BENEFICIARY_STATUS_WEIGHTS,
            k=1
        )[0],
        "customer_offset": index,
        "account_offset": (index * 7) % 100
    }


def generate_external_beneficiary(index):
    return {
        "beneficiary_type": "EXTERNAL",
        "beneficiary_name": generate_beneficiary_name(),
        "nickname": generate_nickname(
            generate_beneficiary_name(), index
        ),
        "beneficiary_account_number":
            generate_external_account_number(index),
        "bank_name": random.choice(BANK_NAMES),
        "ifsc_code": generate_ifsc_code(),
        "account_type": random.choice(ACCOUNT_TYPES),
        "beneficiary_status": random.choices(
            BENEFICIARY_STATUSES,
            weights=BENEFICIARY_STATUS_WEIGHTS,
            k=1
        )[0],
        "customer_offset": index - 1,
        "account_offset": None
    }


def generate_beneficiaries():

    beneficiaries = []

    # Generate 100 internal beneficiaries.
    for index in range(TOTAL_CUSTOMERS):

        beneficiary = generate_internal_beneficiary(index)

        beneficiary["beneficiary_number"] = (
            index + 1
        )

        beneficiaries.append(beneficiary)

    # Generate 100 external beneficiaries.
    for index in range(TOTAL_CUSTOMERS):

        beneficiary = generate_external_beneficiary(
            index + 1
        )

        beneficiary["beneficiary_number"] = (
            TOTAL_CUSTOMERS + index + 1
        )

        beneficiaries.append(beneficiary)

    random.shuffle(beneficiaries)

    return beneficiaries


# ============================================================
# SQL FORMATTING
# ============================================================

def sql_value(value):

    if value is None:
        return "NULL"

    if isinstance(value, str):
        escaped_value = value.replace("\\", "\\\\")
        escaped_value = escaped_value.replace("'", "''")

        return f"'{escaped_value}'"

    return str(value)


# ============================================================
# SQL GENERATION
# ============================================================

def generate_sql(beneficiaries):

    sql_lines = [
        "-- BankMind AI Beneficiary Seed Data",
        "-- 200 Synthetic Beneficiary Records",
        "-- 100 Internal and 100 External Beneficiaries",
        "",
        "USE bankmind_ai;",
        "",
        "START TRANSACTION;",
        ""
    ]

    for beneficiary in beneficiaries:

        customer_offset = beneficiary["customer_offset"]

        # Select an existing customer.
        customer_sql = f"""
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET {customer_offset}
)
"""

        if beneficiary["beneficiary_type"] == "INTERNAL":

            account_offset = beneficiary["account_offset"]

            # Select an account belonging to a different customer.
            account_id_sql = f"""
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> {customer_sql}
    ORDER BY account_id
    LIMIT 1 OFFSET {account_offset}
)
"""

            account_number_sql = f"""
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> {customer_sql}
    ORDER BY account_id
    LIMIT 1 OFFSET {account_offset}
)
"""

            beneficiary_account_id_sql = account_id_sql
            beneficiary_account_number_sql = account_number_sql

        else:

            beneficiary_account_id_sql = "NULL"

            beneficiary_account_number_sql = sql_value(
                beneficiary["beneficiary_account_number"]
            )

        sql = f"""
INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    {customer_sql},
    {beneficiary_account_id_sql},
    {sql_value(beneficiary["beneficiary_name"])},
    {sql_value(beneficiary["nickname"])},
    {sql_value(beneficiary["beneficiary_type"])},
    {beneficiary_account_number_sql},
    {sql_value(beneficiary["bank_name"])},
    {sql_value(beneficiary["ifsc_code"])},
    {sql_value(beneficiary["account_type"])},
    {sql_value(beneficiary["beneficiary_status"])}
);
"""

        sql_lines.append(sql)

    sql_lines.extend([
        "",
        "COMMIT;",
        "",
        "-- End of beneficiary seed data"
    ])

    return "\n".join(sql_lines)


# ============================================================
# SAVE SQL FILE
# ============================================================

def save_sql_file(sql_content):

    OUTPUT_FILE.write_text(
        sql_content,
        encoding="utf-8"
    )

    print("\nBeneficiary SQL file generated successfully!")

    print(f"Output file: {OUTPUT_FILE}")

    print(f"Target beneficiaries: {TOTAL_BENEFICIARIES}")

    print(f"Internal beneficiaries: {INTERNAL_BENEFICIARIES}")

    print(f"External beneficiaries: {EXTERNAL_BENEFICIARIES}")


# ============================================================
# MAIN FUNCTION
# ============================================================

def main():

    print("=" * 65)

    print("BANKMIND AI - BENEFICIARY DATA GENERATOR")

    print("=" * 65)

    print("\nGenerating synthetic beneficiaries...")

    beneficiaries = generate_beneficiaries()

    print(f"Generated beneficiaries: {len(beneficiaries)}")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(beneficiaries)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)

    print("BENEFICIARY GENERATION COMPLETED")

    print("=" * 65)


# ============================================================
# APPLICATION ENTRY POINT
# ============================================================

if __name__ == "__main__":
    main()
