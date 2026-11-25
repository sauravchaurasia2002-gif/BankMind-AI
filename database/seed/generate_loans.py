import random
import math

from datetime import datetime, timedelta
from dateutil.relativedelta import relativedelta
from pathlib import Path

# ============================================================
# BANKMIND AI - LOAN DATA GENERATOR CONFIGURATION
# ============================================================

TOTAL_LOANS = 100

random.seed(42)

OUTPUT_FILE = Path(__file__).with_name("seed_loans.sql")

LOAN_HISTORY_DAYS = 1095

CURRENCY_CODE = "INR"

# Loan types supported by the database
LOAN_TYPES = [
    "PERSONAL",
    "HOME",
    "CAR",
    "EDUCATION",
    "BUSINESS"
]

# Loan statuses supported by the database
LOAN_STATUSES = [
    "PENDING",
    "UNDER_REVIEW",
    "APPROVED",
    "REJECTED",
    "ACTIVE",
    "CLOSED",
    "DEFAULTED"
]

# Distribution of loan statuses
LOAN_STATUS_WEIGHTS = [10, 10, 10, 10, 40, 15, 5]

# Loan amount ranges (INR)
LOAN_AMOUNT_RANGES = {
    "PERSONAL": (50000, 1000000),
    "HOME": (1000000, 7500000),
    "CAR": (300000, 2500000),
    "EDUCATION": (100000, 2000000),
    "BUSINESS": (500000, 5000000)
}

# Annual interest rate ranges (percentage)
INTEREST_RATE_RANGES = {
    "PERSONAL": (10.00, 18.00),
    "HOME": (7.50, 10.50),
    "CAR": (8.00, 13.00),
    "EDUCATION": (7.00, 12.00),
    "BUSINESS": (9.00, 16.00)
}

# Loan tenure ranges (months)
TENURE_RANGES = {
    "PERSONAL": (12, 60),
    "HOME": (60, 240),
    "CAR": (12, 84),
    "EDUCATION": (12, 120),
    "BUSINESS": (12, 120)
}

# ============================================================
# EMI CALCULATION
# ============================================================

def calculate_emi(principal_amount, annual_interest_rate, tenure_months):
    """
    Calculate the monthly EMI for a loan.

    Args:
        principal_amount: Original loan amount.
        annual_interest_rate: Annual interest rate in percentage.
        tenure_months: Loan duration in months.

    Returns:
        Monthly EMI rounded to two decimal places.
    """

    monthly_interest_rate = annual_interest_rate / (12 * 100)

    if monthly_interest_rate == 0:
        emi = principal_amount / tenure_months
    else:
        rate_factor = (1 + monthly_interest_rate) ** tenure_months

        emi = (
            principal_amount
            * monthly_interest_rate
            * rate_factor
            / (rate_factor - 1)
        )

    return round(emi, 2)

# ============================================================
# LOAN DATE GENERATION
# ============================================================

def generate_application_date():
    """
    Generate a random loan application date
    within the configured loan history period.
    """

    current_datetime = datetime.now()

    random_days = random.randint(0, LOAN_HISTORY_DAYS)
    random_seconds = random.randint(0, 86399)

    return current_datetime - timedelta(
        days=random_days,
        seconds=random_seconds
    )

# ============================================================
# LOAN APPROVAL AND DISBURSEMENT DATES
# ============================================================

def generate_loan_dates(application_at, loan_status, tenure_months):
    """
    Generate logically ordered loan lifecycle dates.

    Returns:
        Dictionary containing approved_at,
        disbursed_at and maturity_date.
    """

    current_datetime = datetime.now()

    approved_at = None
    disbursed_at = None
    maturity_date = None

    approved_statuses = [
        "APPROVED",
        "ACTIVE",
        "CLOSED",
        "DEFAULTED"
    ]

    disbursed_statuses = [
        "ACTIVE",
        "CLOSED",
        "DEFAULTED"
    ]

    if loan_status in approved_statuses:
        approval_delay = random.randint(2, 30)

        approved_at = min(
            application_at + timedelta(days=approval_delay),
            current_datetime
        )

    if loan_status in disbursed_statuses:
        disbursement_delay = random.randint(1, 15)

        disbursed_at = min(
            approved_at + timedelta(days=disbursement_delay),
            current_datetime
        )

        maturity_date = (
            disbursed_at + relativedelta(months=tenure_months)
        )

    return {
        "approved_at": approved_at,
        "disbursed_at": disbursed_at,
        "maturity_date": maturity_date
    }

# ============================================================
# LOAN PURPOSE AND COLLATERAL DETAILS
# ============================================================

LOAN_PURPOSES = {
    "PERSONAL": [
        "Medical expenses",
        "Wedding expenses",
        "Home renovation",
        "Personal financial needs",
        "Travel expenses"
    ],
    "HOME": [
        "Purchase of residential property",
        "Construction of a new house",
        "Home renovation",
        "Purchase of apartment"
    ],
    "CAR": [
        "Purchase of new car",
        "Purchase of used car",
        "Vehicle upgrade"
    ],
    "EDUCATION": [
        "Higher education",
        "Engineering studies",
        "Management studies",
        "Overseas education",
        "Professional certification"
    ],
    "BUSINESS": [
        "Business expansion",
        "Working capital",
        "Purchase of equipment",
        "Business infrastructure",
        "Inventory financing"
    ]
}

COLLATERAL_DESCRIPTIONS = {
    "PERSONAL": [None, None, None],
    "HOME": [
        "Residential property",
        "Apartment property",
        "House property"
    ],
    "CAR": [
        "Vehicle hypothecation",
        "Car registration as collateral"
    ],
    "EDUCATION": [
        None,
        None,
        "Property guarantee"
    ],
    "BUSINESS": [
        "Commercial property",
        "Business equipment",
        "Fixed deposit security"
    ]
}

# ============================================================
# LOAN FINANCIAL DETAILS
# ============================================================

def generate_loan_type():
    return random.choice(LOAN_TYPES)


def generate_principal_amount(loan_type):
    minimum, maximum = LOAN_AMOUNT_RANGES[loan_type]

    return round(
        random.uniform(minimum, maximum),
        2
    )


def generate_interest_rate(loan_type):
    minimum, maximum = INTEREST_RATE_RANGES[loan_type]

    return round(
        random.uniform(minimum, maximum),
        2
    )


def generate_tenure(loan_type):
    minimum, maximum = TENURE_RANGES[loan_type]

    return random.choice(
        range(minimum, maximum + 1, 12)
    )


def generate_loan_purpose(loan_type):
    return random.choice(LOAN_PURPOSES[loan_type])


def generate_collateral(loan_type):
    return random.choice(COLLATERAL_DESCRIPTIONS[loan_type])

# ============================================================
# OUTSTANDING PRINCIPAL GENERATION
# ============================================================

def generate_outstanding_principal(principal_amount, loan_status):
    """
    Generate outstanding principal based on loan status.
    """

    if loan_status == "CLOSED":
        return 0.00

    if loan_status in ["PENDING", "UNDER_REVIEW", "REJECTED", "APPROVED"]:
        return 0.00

    if loan_status == "ACTIVE":
        remaining_percentage = random.uniform(0.20, 0.95)

    elif loan_status == "DEFAULTED":
        remaining_percentage = random.uniform(0.40, 1.00)

    else:
        remaining_percentage = 0.00

    outstanding = principal_amount * remaining_percentage

    return round(
        min(outstanding, principal_amount),
        2
    )

# ============================================================
# MAIN LOAN RECORD GENERATION
# ============================================================

TOTAL_ACCOUNTS = 150
TOTAL_USERS = 10


def generate_loan_number(index):
    today = datetime.now().strftime("%Y%m%d")
    return f"BML{today}{index:06d}"


def generate_loans():
    """
    Generate synthetic loan records.

    Account, customer and branch relationships
    are resolved later using SQL subqueries.
    """

    loans = []

    for index in range(1, TOTAL_LOANS + 1):

        loan_type = generate_loan_type()

        loan_status = random.choices(
            LOAN_STATUSES,
            weights=LOAN_STATUS_WEIGHTS,
            k=1
        )[0]

        principal_amount = generate_principal_amount(loan_type)

        interest_rate = generate_interest_rate(loan_type)

        tenure_months = generate_tenure(loan_type)

        application_at = generate_application_date()

        loan_dates = generate_loan_dates(
            application_at,
            loan_status,
            tenure_months
        )

        approved_statuses = [
            "APPROVED",
            "ACTIVE",
            "CLOSED",
            "DEFAULTED"
        ]

        disbursed_statuses = [
            "ACTIVE",
            "CLOSED",
            "DEFAULTED"
        ]

        if loan_status in approved_statuses:
            emi_amount = calculate_emi(
                principal_amount,
                interest_rate,
                tenure_months
            )
        else:
            emi_amount = None

        outstanding_principal = generate_outstanding_principal(
            principal_amount,
            loan_status
        )

        account_offset = random.randrange(TOTAL_ACCOUNTS)

        if loan_status in disbursed_statuses:
            disbursement_account_offset = account_offset
        else:
            disbursement_account_offset = None

        if loan_status in approved_statuses:
            approved_by_user_offset = random.randrange(TOTAL_USERS)
        else:
            approved_by_user_offset = None

        loan = {
            "loan_number": generate_loan_number(index),
            "loan_type": loan_type,
            "loan_purpose": generate_loan_purpose(loan_type),
            "principal_amount": principal_amount,
            "interest_rate": interest_rate,
            "tenure_months": tenure_months,
            "emi_amount": emi_amount,
            "outstanding_principal": outstanding_principal,
            "loan_status": loan_status,
            "application_at": application_at,
            "approved_at": loan_dates["approved_at"],
            "disbursed_at": loan_dates["disbursed_at"],
            "maturity_date": loan_dates["maturity_date"],
            "collateral_description": generate_collateral(loan_type),
            "account_offset": account_offset,
            "disbursement_account_offset": disbursement_account_offset,
            "approved_by_user_offset": approved_by_user_offset
        }

        loans.append(loan)

    return loans

# ============================================================
# SQL FORMATTING HELPERS
# ============================================================

def sql_value(value):
    """
    Convert Python values into safe SQL literal values.
    """

    if value is None:
        return "NULL"

    if isinstance(value, str):
        escaped_value = value.replace("\\", "\\\\")
        escaped_value = escaped_value.replace("'", "''")
        return f"'{escaped_value}'"

    return str(value)


def format_loan_datetime(value):
    """
    Format Python datetime values for MySQL.
    """

    if value is None:
        return "NULL"

    return f"'{value.strftime('%Y-%m-%d %H:%M:%S')}'"

# ============================================================
# MYSQL INSERT STATEMENT GENERATION
# ============================================================

def generate_sql(loans):

    sql_lines = [
        "-- BankMind AI Loan Seed Data",
        "-- 100 Synthetic Loan Records",
        "",
        "USE bankmind_ai;",
        "",
        "START TRANSACTION;",
        ""
    ]

    for loan in loans:

        if loan["disbursement_account_offset"] is None:
            disbursement_account_sql = "NULL"
        else:
            disbursement_account_sql = "a.account_id"

        if loan["approved_by_user_offset"] is None:
            approved_by_user_sql = "NULL"
        else:
            approved_by_user_sql = f"""
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET {loan["approved_by_user_offset"]}
)
"""

        sql = f"""
INSERT INTO loans (
    customer_id,
    branch_id,
    disbursement_account_id,
    approved_by_user_id,
    loan_number,
    loan_type,
    loan_purpose,
    principal_amount,
    interest_rate,
    tenure_months,
    emi_amount,
    outstanding_principal,
    currency_code,
    loan_status,
    application_at,
    approved_at,
    disbursed_at,
    maturity_date,
    collateral_description
)
SELECT
    a.customer_id,
    a.branch_id,
    {disbursement_account_sql},
    {approved_by_user_sql},
    {sql_value(loan["loan_number"])},
    {sql_value(loan["loan_type"])},
    {sql_value(loan["loan_purpose"])},
    {loan["principal_amount"]:.2f},
    {loan["interest_rate"]:.2f},
    {loan["tenure_months"]},
    {sql_value(loan["emi_amount"])},
    {loan["outstanding_principal"]:.2f},
    '{CURRENCY_CODE}',
    {sql_value(loan["loan_status"])},
    {format_loan_datetime(loan["application_at"])},
    {format_loan_datetime(loan["approved_at"])},
    {format_loan_datetime(loan["disbursed_at"])},
    {format_loan_datetime(loan["maturity_date"])},
    {sql_value(loan["collateral_description"])}
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET {loan["account_offset"]};
"""

        sql_lines.append(sql)

    sql_lines.extend([
        "",
        "COMMIT;"
    ])

    return "\n".join(sql_lines)

# ============================================================
# SAVE GENERATED SQL FILE
# ============================================================

def save_sql_file(sql_content):

    OUTPUT_FILE.write_text(
        sql_content,
        encoding="utf-8"
    )

    print("\nLoan SQL file generated successfully!")
    print(f"Output file: {OUTPUT_FILE}")
    print(f"Target loans: {TOTAL_LOANS}")

    # ============================================================
    # MAIN EXECUTION
    # ============================================================

def main():
    print("=" * 65)
    print("BANKMIND AI - LOAN DATA GENERATOR")
    print("=" * 65)

    print("\nGenerating synthetic loan records...")

    loans = generate_loans()

    print(f"Generated loans: {len(loans)}")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(loans)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)
    print("LOAN GENERATION COMPLETED")
    print("=" * 65)

if __name__ == "__main__":
    main()