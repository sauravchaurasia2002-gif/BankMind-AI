
import random
from pathlib import Path

# ============================================================
# BANKMIND AI - LOAN REPAYMENT DATA GENERATOR
# ============================================================

# Configuration
random.seed(42)

OUTPUT_FILE = Path(__file__).with_name("seed_loan_repayments.sql")

DATABASE_NAME = "bankmind_ai"

# Generate repayment schedules up to this many months
# beyond the current date.
FUTURE_SCHEDULE_MONTHS = 3

# Maximum supported loan tenure in months.
MAX_INSTALLMENTS = 240

# ============================================================
# PAYMENT MODES
# ============================================================

PAYMENT_MODES = [
    "CASH",
    "UPI",
    "NEFT",
    "RTGS",
    "IMPS",
    "AUTO_DEBIT",
    "CHEQUE",
    "OTHER"
]

# ============================================================
# ELIGIBLE LOAN STATUSES
# ============================================================

ELIGIBLE_LOAN_STATUSES = [
    "ACTIVE",
    "CLOSED",
    "DEFAULTED"
]

# ============================================================
# SQL GENERATION
# ============================================================

def generate_sql():

    sql = f"""
-- ============================================================
-- BANKMIND AI
-- SYNTHETIC LOAN REPAYMENT SEED DATA
-- ============================================================

USE {DATABASE_NAME};

START TRANSACTION;

-- ============================================================
-- GENERATE INSTALLMENT NUMBERS
-- ============================================================

INSERT INTO loan_repayments (
    loan_id,
    installment_number,
    due_date,
    principal_amount,
    interest_amount,
    total_amount,
    paid_amount,
    payment_status,
    payment_date,
    payment_reference,
    payment_mode
)

WITH RECURSIVE installment_numbers AS (

    SELECT 1 AS installment_number

    UNION ALL

    SELECT installment_number + 1
    FROM installment_numbers
    WHERE installment_number < {MAX_INSTALLMENTS}

),

-- ============================================================
-- SELECT ELIGIBLE LOANS AND CALCULATE INSTALLMENT DATES
-- ============================================================

repayment_schedule AS (

    SELECT
        l.loan_id,
        l.loan_status,
        l.principal_amount,
        l.interest_rate,
        l.emi_amount,
        l.tenure_months,

        n.installment_number,

        DATE_ADD(
            DATE(l.disbursed_at),
            INTERVAL n.installment_number MONTH
        ) AS due_date,

        l.interest_rate / 1200.0 AS monthly_rate

    FROM loans l

    CROSS JOIN installment_numbers n

    WHERE l.loan_status IN (
        'ACTIVE',
        'CLOSED',
        'DEFAULTED'
    )

    AND l.disbursed_at IS NOT NULL

    AND l.emi_amount IS NOT NULL

    AND n.installment_number <= l.tenure_months

    AND DATE_ADD(
        DATE(l.disbursed_at),
        INTERVAL n.installment_number MONTH
    ) <= DATE_ADD(
        CURDATE(),
        INTERVAL {FUTURE_SCHEDULE_MONTHS} MONTH
    )

),

-- ============================================================
-- CALCULATE OPENING PRINCIPAL FOR EACH INSTALLMENT
-- ============================================================

installment_balances AS (

    SELECT
        *,

        CASE

            WHEN monthly_rate = 0 THEN
                GREATEST(
                    0,
                    principal_amount
                    - emi_amount * (installment_number - 1)
                )

            ELSE
                GREATEST(
                    0,
                    principal_amount
                    * POWER(
                        1 + monthly_rate,
                        installment_number - 1
                    )
                    -
                    emi_amount
                    *
                    (
                        POWER(
                            1 + monthly_rate,
                            installment_number - 1
                        ) - 1
                    )
                    / monthly_rate
                )

        END AS opening_principal

    FROM repayment_schedule

),

-- ============================================================
-- CALCULATE PRINCIPAL AND INTEREST COMPONENTS
-- ============================================================

installment_amounts AS (

    SELECT
        *,

        ROUND(
            opening_principal * monthly_rate,
            2
        ) AS interest_component,

        ROUND(
            LEAST(
                opening_principal,
                GREATEST(
                    0,
                    emi_amount -
                    opening_principal * monthly_rate
                )
            ),
            2
        ) AS principal_component

    FROM installment_balances

),

-- ============================================================
-- DETERMINE PAYMENT STATUS
-- ============================================================

payment_details AS (

    SELECT
        *,

        ROUND(
            principal_component + interest_component,
            2
        ) AS installment_total,

        CASE

            -- Future installment
            WHEN due_date > CURDATE()
                THEN 'PENDING'

            -- Closed loans are treated as fully paid
            WHEN loan_status = 'CLOSED'
                THEN 'PAID'

            -- Defaulted loans have a higher probability
            -- of overdue or failed installments
            WHEN loan_status = 'DEFAULTED'
                AND MOD(loan_id + installment_number, 10) < 6
                THEN 'OVERDUE'

            WHEN loan_status = 'DEFAULTED'
                AND MOD(loan_id + installment_number, 10) = 6
                THEN 'FAILED'

            WHEN loan_status = 'DEFAULTED'
                AND MOD(loan_id + installment_number, 10) = 7
                THEN 'PARTIAL'

            WHEN loan_status = 'DEFAULTED'
                THEN 'PAID'

            -- Active loan payment distribution
            WHEN MOD(loan_id + installment_number, 20) = 0
                THEN 'FAILED'

            WHEN MOD(loan_id + installment_number, 20) IN (1, 2)
                THEN 'PARTIAL'

            WHEN MOD(loan_id + installment_number, 20) IN (3, 4, 5)
                THEN 'OVERDUE'

            ELSE 'PAID'

        END AS generated_status

    FROM installment_amounts

),

-- ============================================================
-- CALCULATE ACTUAL PAID AMOUNT
-- ============================================================

final_repayments AS (

    SELECT
        *,

        CASE

            WHEN generated_status = 'PAID'
                THEN installment_total

            WHEN generated_status = 'PARTIAL'
                THEN ROUND(installment_total * 0.50, 2)

            ELSE 0.00

        END AS generated_paid_amount

    FROM payment_details

)

-- ============================================================
-- INSERT GENERATED REPAYMENT RECORDS
-- ============================================================

SELECT

    loan_id,

    installment_number,

    due_date,

    principal_component,

    interest_component,

    installment_total,

    generated_paid_amount,

    generated_status,

    CASE

        WHEN generated_status IN ('PAID', 'PARTIAL')
            THEN CAST(due_date AS DATETIME)

        ELSE NULL

    END AS payment_date,

    CASE

        WHEN generated_status IN ('PAID', 'PARTIAL')
            THEN CONCAT(
                'BMPR',
                LPAD(loan_id, 8, '0'),
                LPAD(installment_number, 4, '0')
            )

        ELSE NULL

    END AS payment_reference,

    CASE

        WHEN generated_status IN ('PAID', 'PARTIAL')
            THEN CASE MOD(loan_id + installment_number, 8)

                WHEN 0 THEN 'CASH'
                WHEN 1 THEN 'UPI'
                WHEN 2 THEN 'NEFT'
                WHEN 3 THEN 'RTGS'
                WHEN 4 THEN 'IMPS'
                WHEN 5 THEN 'AUTO_DEBIT'
                WHEN 6 THEN 'CHEQUE'
                ELSE 'OTHER'

            END

        ELSE NULL

    END AS payment_mode

FROM final_repayments

WHERE installment_total > 0;

COMMIT;

-- ============================================================
-- END OF LOAN REPAYMENT SEED DATA
-- ============================================================
"""

    return sql


# ============================================================
# SAVE SQL FILE
# ============================================================

def save_sql_file(sql_content):

    OUTPUT_FILE.write_text(
        sql_content,
        encoding="utf-8"
    )

    print("\nLoan repayment SQL file generated successfully!")

    print(f"Output file: {OUTPUT_FILE}")

    print(f"Maximum installments per loan: {MAX_INSTALLMENTS}")

    print(
        f"Future scheduling window: "
        f"{FUTURE_SCHEDULE_MONTHS} months"
    )


# ============================================================
# MAIN FUNCTION
# ============================================================

def main():

    print("=" * 65)

    print("BANKMIND AI - LOAN REPAYMENT DATA GENERATOR")

    print("=" * 65)

    print("\nGenerating MySQL repayment schedule...")

    sql_content = generate_sql()

    print("\nSaving SQL file...")

    save_sql_file(sql_content)

    print("\n" + "=" * 65)

    print("LOAN REPAYMENT SQL GENERATION COMPLETED")

    print("=" * 65)


# ============================================================
# APPLICATION ENTRY POINT
# ============================================================

if __name__ == "__main__":
    main()
