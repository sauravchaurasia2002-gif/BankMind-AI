
"""
BankMind AI - Customer Seed Data Generator

Purpose:
    Generate 100 synthetic Indian bank customers
    and save them as MySQL INSERT statements.

Output:
    database/seed/seed_customers.sql
"""

import random
from pathlib import Path

from faker import Faker


# ============================================================
# 1. CONFIGURATION
# ============================================================

TOTAL_CUSTOMERS = 100

# Use Indian locale for realistic Indian customer information.
fake = Faker("en_IN")

# Existing branch IDs from the BankMind AI database.
BRANCH_IDS = [1, 2, 3, 4, 5]

# Allowed values from the MySQL ENUM definitions.
KYC_STATUSES = ["PENDING", "VERIFIED", "REJECTED"]

CUSTOMER_STATUSES = ["ACTIVE", "INACTIVE", "BLOCKED"]


# ============================================================
# 2. HELPER FUNCTIONS
# ============================================================

def generate_customer_number(index):
    """Generate a unique customer number."""

    return f"CUST2026{index:06d}"


def generate_phone_number():
    """Generate a valid-looking Indian 10-digit mobile number."""

    first_digit = random.choice("6789")
    remaining_digits = fake.numerify("#########")

    return first_digit + remaining_digits


def escape_sql(value):
    """Escape text values before inserting them into SQL."""

    if value is None:
        return "NULL"

    value = str(value)

    value = value.replace("\\", "\\\\")
    value = value.replace("'", "''")

    return f"'{value}'"


# ============================================================
# 3. GENERATE CUSTOMER DATA
# ============================================================

def generate_customers():

    customers = []

    for index in range(1, TOTAL_CUSTOMERS + 1):

        # Generate a unique email address.
        email = fake.unique.email()

        customer = {
            "branch_id": random.choice(BRANCH_IDS),

            "customer_number": generate_customer_number(index),

            "first_name": fake.first_name(),

            "last_name": fake.last_name(),

            "date_of_birth": fake.date_of_birth(
                minimum_age=18,
                maximum_age=85
            ).isoformat(),

            "email": email,

            "phone": generate_phone_number(),

            "address": fake.street_address(),

            "city": fake.city(),

            "state": fake.state(),

            "postal_code": fake.postcode(),

            "country": "India",

            "kyc_status": random.choices(
                KYC_STATUSES,
                weights=[20, 70, 10],
                k=1
            )[0],

            "customer_status": random.choices(
                CUSTOMER_STATUSES,
                weights=[80, 15, 5],
                k=1
            )[0]
        }

        customers.append(customer)

    return customers


# ============================================================
# 4. GENERATE SQL INSERT STATEMENTS
# ============================================================

def generate_sql(customers):

    sql_lines = []

    sql_lines.append("-- BankMind AI: Customer Seed Data")
    sql_lines.append("-- Generated using Python Faker")
    sql_lines.append("-- Total synthetic customers: 100")
    sql_lines.append("")
    sql_lines.append("USE bankmind_ai;")
    sql_lines.append("")

    sql_lines.append("START TRANSACTION;")
    sql_lines.append("")

    sql_lines.append("""
INSERT INTO customers (
    branch_id,
    customer_number,
    first_name,
    last_name,
    date_of_birth,
    email,
    phone,
    address,
    city,
    state,
    postal_code,
    country,
    kyc_status,
    customer_status
)
VALUES
""".strip())

    value_rows = []

    for customer in customers:

        values = [
            str(customer["branch_id"]),
            escape_sql(customer["customer_number"]),
            escape_sql(customer["first_name"]),
            escape_sql(customer["last_name"]),
            escape_sql(customer["date_of_birth"]),
            escape_sql(customer["email"]),
            escape_sql(customer["phone"]),
            escape_sql(customer["address"]),
            escape_sql(customer["city"]),
            escape_sql(customer["state"]),
            escape_sql(customer["postal_code"]),
            escape_sql(customer["country"]),
            escape_sql(customer["kyc_status"]),
            escape_sql(customer["customer_status"])
        ]

        value_rows.append(
            "    (" + ", ".join(values) + ")"
        )

    sql_lines.append(",\n".join(value_rows) + ";")

    sql_lines.append("")
    sql_lines.append("COMMIT;")

    return "\n".join(sql_lines)


# ============================================================
# 5. SAVE SQL FILE
# ============================================================

def save_sql_file(sql_content):

    output_path = Path(__file__).with_name(
        "seed_customers.sql"
    )

    output_path.write_text(
        sql_content,
        encoding="utf-8"
    )

    print("\nCustomer SQL file generated successfully!")

    print(f"Output file: {output_path}")

    print(f"Total customers generated: {TOTAL_CUSTOMERS}")


# ============================================================
# 6. MAIN EXECUTION
# ============================================================

def main():

    print("=" * 60)
    print("BANKMIND AI - CUSTOMER DATA GENERATOR")
    print("=" * 60)

    print("\nGenerating 100 synthetic Indian customers...")

    customers = generate_customers()

    print("Customer data generated successfully!")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(customers)

    save_sql_file(sql_content)

    print("\n" + "=" * 60)
    print("CUSTOMER DATA GENERATION COMPLETED")
    print("=" * 60)


if __name__ == "__main__":
    main()
