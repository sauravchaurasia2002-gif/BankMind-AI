
import random
import json
from datetime import datetime, timedelta
from pathlib import Path

# ============================================================
# BANKMIND AI - AUDIT LOG DATA GENERATOR
# ============================================================

TOTAL_AUDIT_LOGS = 500
TOTAL_USERS = 10

random.seed(42)

OUTPUT_FILE = Path(__file__).with_name(
    "seed_audit_logs.sql"
)

# ============================================================
# ACTOR CONFIGURATION
# ============================================================

ACTOR_TYPES = ["USER", "SYSTEM", "AI_AGENT"]

ACTOR_TYPE_WEIGHTS = [60, 25, 15]

SYSTEM_ACTORS = [
    "BankMind Scheduler",
    "Notification Service",
    "Banking System",
    "Transaction Processor",
    "Loan Processing Service"
]

AI_ACTORS = [
    "BankMind AI Assistant",
    "Risk Analysis Agent",
    "Financial Insights Agent",
    "Loan Analysis Agent",
    "Fraud Detection Agent"
]

USER_NAMES = [
    "Rajesh Kumar",
    "Priya Sharma",
    "Amit Verma",
    "Neha Singh",
    "Rahul Gupta",
    "Sneha Patel",
    "Arjun Mehta",
    "Pooja Joshi",
    "Vikram Shah",
    "Anjali Rao"
]

# ============================================================
# ACTION AND ENTITY CONFIGURATION
# ============================================================

AUDIT_EVENTS = [
    {
        "action": "USER_LOGIN",
        "entity_type": "USER",
        "description": "User successfully logged into the banking platform."
    },
    {
        "action": "USER_LOGOUT",
        "entity_type": "USER",
        "description": "User logged out of the banking platform."
    },
    {
        "action": "CUSTOMER_CREATED",
        "entity_type": "CUSTOMER",
        "description": "A new customer record was created."
    },
    {
        "action": "CUSTOMER_UPDATED",
        "entity_type": "CUSTOMER",
        "description": "Customer information was updated."
    },
    {
        "action": "ACCOUNT_CREATED",
        "entity_type": "ACCOUNT",
        "description": "A new bank account was created."
    },
    {
        "action": "ACCOUNT_STATUS_UPDATED",
        "entity_type": "ACCOUNT",
        "description": "Bank account status was changed."
    },
    {
        "action": "TRANSACTION_PROCESSED",
        "entity_type": "TRANSACTION",
        "description": "A banking transaction was processed."
    },
    {
        "action": "TRANSACTION_FAILED",
        "entity_type": "TRANSACTION",
        "description": "A banking transaction failed during processing."
    },
    {
        "action": "LOAN_APPLICATION_CREATED",
        "entity_type": "LOAN",
        "description": "A new loan application was submitted."
    },
    {
        "action": "LOAN_STATUS_UPDATED",
        "entity_type": "LOAN",
        "description": "Loan application status was updated."
    },
    {
        "action": "EMI_PAYMENT_RECORDED",
        "entity_type": "LOAN_REPAYMENT",
        "description": "A loan installment payment was recorded."
    },
    {
        "action": "BENEFICIARY_ADDED",
        "entity_type": "BENEFICIARY",
        "description": "A new payment beneficiary was added."
    },
    {
        "action": "BENEFICIARY_UPDATED",
        "entity_type": "BENEFICIARY",
        "description": "Beneficiary information was updated."
    },
    {
        "action": "CARD_BLOCKED",
        "entity_type": "CARD",
        "description": "A bank card was blocked."
    },
    {
        "action": "CARD_ACTIVATED",
        "entity_type": "CARD",
        "description": "A bank card was activated."
    },
    {
        "action": "REPORT_GENERATED",
        "entity_type": "REPORT",
        "description": "A banking report was generated."
    },
    {
        "action": "AI_INSIGHT_GENERATED",
        "entity_type": "AI_INSIGHT",
        "description": "An AI-generated banking insight was created."
    },
    {
        "action": "RISK_ANALYSIS_COMPLETED",
        "entity_type": "RISK_ANALYSIS",
        "description": "AI risk analysis was completed."
    },
    {
        "action": "FRAUD_ALERT_GENERATED",
        "entity_type": "SECURITY_ALERT",
        "description": "A potential suspicious activity alert was generated."
    },
    {
        "action": "SYSTEM_BACKUP_COMPLETED",
        "entity_type": "SYSTEM",
        "description": "Scheduled system backup completed successfully."
    },
    {
        "action": "DATA_VALIDATION_COMPLETED",
        "entity_type": "SYSTEM",
        "description": "Banking data validation was completed."
    }
]

# ============================================================
# ENTITY ID CONFIGURATION
# ============================================================

ENTITY_ID_RANGES = {
    "USER": (1, 10),
    "CUSTOMER": (1, 100),
    "ACCOUNT": (1, 150),
    "TRANSACTION": (1, 500),
    "LOAN": (1, 100),
    "LOAN_REPAYMENT": (1, 1245),
    "BENEFICIARY": (1, 200),
    "CARD": (1, 150),
    "REPORT": (1, 100),
    "AI_INSIGHT": (1, 100),
    "RISK_ANALYSIS": (1, 100),
    "SECURITY_ALERT": (1, 100),
    "SYSTEM": (1, 10)
}

# ============================================================
# NETWORK AND REQUEST CONFIGURATION
# ============================================================

IP_ADDRESSES = [
    "192.168.1.10",
    "192.168.1.15",
    "192.168.1.20",
    "10.0.0.15",
    "10.0.0.25",
    "172.16.0.10",
    "127.0.0.1"
]

USER_AGENTS = [
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0",
    "Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0",
    "Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15",
    "BankMind AI Internal Service",
    "BankMind API Client/1.0"
]

# ============================================================
# GENERATION CONFIGURATION
# ============================================================

AUDIT_HISTORY_DAYS = 730

# ============================================================
# GENERATE TIMESTAMP
# ============================================================

def generate_created_at():

    current_datetime = datetime.now()

    random_days = random.randint(
        0,
        AUDIT_HISTORY_DAYS
    )

    random_seconds = random.randint(
        0,
        86399
    )

    return current_datetime - timedelta(
        days=random_days,
        seconds=random_seconds
    )


# ============================================================
# GENERATE ACTOR
# ============================================================

def generate_actor(actor_type):

    if actor_type == "USER":

        user_id = random.randint(1, TOTAL_USERS)

        actor_name = USER_NAMES[user_id - 1]

        return user_id, actor_name

    elif actor_type == "SYSTEM":

        actor_name = random.choice(SYSTEM_ACTORS)

        return None, actor_name

    elif actor_type == "AI_AGENT":

        actor_name = random.choice(AI_ACTORS)

        return None, actor_name

    raise ValueError(
        f"Unsupported actor type: {actor_type}"
    )


# ============================================================
# GENERATE OLD AND NEW JSON VALUES
# ============================================================

def generate_audit_values(action):

    if action == "USER_LOGIN":

        old_values = {
            "login_status": "LOGGED_OUT"
        }

        new_values = {
            "login_status": "LOGGED_IN"
        }

    elif action == "USER_LOGOUT":

        old_values = {
            "login_status": "LOGGED_IN"
        }

        new_values = {
            "login_status": "LOGGED_OUT"
        }

    elif action == "CUSTOMER_CREATED":

        old_values = None

        new_values = {
            "customer_status": "ACTIVE",
            "record_source": "BANK_BRANCH"
        }

    elif action == "CUSTOMER_UPDATED":

        old_values = {
            "address": "Old customer address"
        }

        new_values = {
            "address": "Updated customer address"
        }

    elif action == "ACCOUNT_CREATED":

        old_values = None

        new_values = {
            "account_status": "ACTIVE",
            "currency_code": "INR"
        }

    elif action == "ACCOUNT_STATUS_UPDATED":

        old_values = {
            "account_status": "ACTIVE"
        }

        new_values = {
            "account_status": "DORMANT"
        }

    elif action == "TRANSACTION_PROCESSED":

        old_values = {
            "transaction_status": "PENDING"
        }

        new_values = {
            "transaction_status": "COMPLETED"
        }

    elif action == "TRANSACTION_FAILED":

        old_values = {
            "transaction_status": "PENDING"
        }

        new_values = {
            "transaction_status": "FAILED"
        }

    elif action == "LOAN_APPLICATION_CREATED":

        old_values = None

        new_values = {
            "loan_status": "PENDING"
        }

    elif action == "LOAN_STATUS_UPDATED":

        old_values = {
            "loan_status": "UNDER_REVIEW"
        }

        new_values = {
            "loan_status": "APPROVED"
        }

    elif action == "EMI_PAYMENT_RECORDED":

        old_values = {
            "payment_status": "PENDING",
            "paid_amount": 0
        }

        new_values = {
            "payment_status": "PAID",
            "paid_amount": 15000
        }

    elif action == "BENEFICIARY_ADDED":

        old_values = None

        new_values = {
            "beneficiary_status": "ACTIVE"
        }

    elif action == "BENEFICIARY_UPDATED":

        old_values = {
            "beneficiary_status": "INACTIVE"
        }

        new_values = {
            "beneficiary_status": "ACTIVE"
        }

    elif action == "CARD_BLOCKED":

        old_values = {
            "card_status": "ACTIVE"
        }

        new_values = {
            "card_status": "BLOCKED"
        }

    elif action == "CARD_ACTIVATED":

        old_values = {
            "card_status": "INACTIVE"
        }

        new_values = {
            "card_status": "ACTIVE"
        }

    elif action == "REPORT_GENERATED":

        old_values = None

        new_values = {
            "report_status": "GENERATED",
            "format": "PDF"
        }

    elif action == "AI_INSIGHT_GENERATED":

        old_values = None

        new_values = {
            "insight_status": "GENERATED",
            "generated_by": "BankMind AI"
        }

    elif action == "RISK_ANALYSIS_COMPLETED":

        old_values = {
            "analysis_status": "IN_PROGRESS"
        }

        new_values = {
            "analysis_status": "COMPLETED",
            "risk_level": random.choice(
                ["LOW", "MEDIUM", "HIGH"]
            )
        }

    elif action == "FRAUD_ALERT_GENERATED":

        old_values = None

        new_values = {
            "alert_status": "OPEN",
            "risk_level": "HIGH"
        }

    elif action == "SYSTEM_BACKUP_COMPLETED":

        old_values = {
            "backup_status": "IN_PROGRESS"
        }

        new_values = {
            "backup_status": "COMPLETED"
        }

    elif action == "DATA_VALIDATION_COMPLETED":

        old_values = {
            "validation_status": "IN_PROGRESS"
        }

        new_values = {
            "validation_status": "COMPLETED",
            "invalid_records": 0
        }

    else:

        old_values = None
        new_values = None

    return old_values, new_values


# ============================================================
# GENERATE ONE AUDIT LOG
# ============================================================

def generate_one_audit_log(index):

    actor_type = random.choices(
        ACTOR_TYPES,
        weights=ACTOR_TYPE_WEIGHTS,
        k=1
    )[0]

    user_id, actor_name = generate_actor(
        actor_type
    )

    event = random.choice(AUDIT_EVENTS)

    action = event["action"]

    entity_type = event["entity_type"]

    minimum, maximum = ENTITY_ID_RANGES[
        entity_type
    ]

    entity_id = str(
        random.randint(minimum, maximum)
    )

    old_values, new_values = generate_audit_values(
        action
    )

    created_at = generate_created_at()

    request_id = f"BM-REQ-{index:06d}"

    audit_log = {
        "user_id": user_id,
        "actor_type": actor_type,
        "actor_name": actor_name,
        "action": action,
        "entity_type": entity_type,
        "entity_id": entity_id,
        "description": event["description"],
        "old_values": old_values,
        "new_values": new_values,
        "ip_address": random.choice(IP_ADDRESSES),
        "user_agent": random.choice(USER_AGENTS),
        "request_id": request_id,
        "created_at": created_at
    }

    return audit_log


# ============================================================
# GENERATE COMPLETE AUDIT DATASET
# ============================================================

def generate_audit_logs():

    audit_logs = []

    for index in range(1, TOTAL_AUDIT_LOGS + 1):

        audit_log = generate_one_audit_log(index)

        audit_logs.append(audit_log)

    return audit_logs


# ============================================================
# SQL FORMATTING
# ============================================================

def sql_value(value):

    if value is None:
        return "NULL"

    if isinstance(value, dict):

        value = json.dumps(
            value,
            ensure_ascii=False
        )

    if isinstance(value, str):

        escaped_value = value.replace("\\", "\\\\")
        escaped_value = escaped_value.replace("'", "''")

        return f"'{escaped_value}'"

    return str(value)


def format_datetime(value):

    return value.strftime(
        "%Y-%m-%d %H:%M:%S"
    )


# ============================================================
# SQL GENERATION
# ============================================================

def generate_sql(audit_logs):

    sql_lines = [
        "-- BankMind AI Audit Log Seed Data",
        "-- 500 Synthetic Audit Log Records",
        "",
        "USE bankmind_ai;",
        "",
        "START TRANSACTION;",
        ""
    ]

    for audit_log in audit_logs:

        user_id = audit_log["user_id"]

        if user_id is None:
            user_id_sql = "NULL"
        else:
            user_id_sql = f"""
(
    SELECT user_id
    FROM users
    WHERE user_id = {user_id}
)
"""

        created_at = format_datetime(
            audit_log["created_at"]
        )

        sql = f"""
INSERT INTO audit_logs (
    user_id,
    actor_type,
    actor_name,
    action,
    entity_type,
    entity_id,
    description,
    old_values,
    new_values,
    ip_address,
    user_agent,
    request_id,
    created_at
)
VALUES (
    {user_id_sql},
    {sql_value(audit_log["actor_type"])},
    {sql_value(audit_log["actor_name"])},
    {sql_value(audit_log["action"])},
    {sql_value(audit_log["entity_type"])},
    {sql_value(audit_log["entity_id"])},
    {sql_value(audit_log["description"])},
    {sql_value(audit_log["old_values"])},
    {sql_value(audit_log["new_values"])},
    {sql_value(audit_log["ip_address"])},
    {sql_value(audit_log["user_agent"])},
    {sql_value(audit_log["request_id"])},
    '{created_at}'
);
"""

        sql_lines.append(sql)

    sql_lines.extend([
        "",
        "COMMIT;",
        "",
        "-- End of audit log seed data"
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

    print("\nAudit log SQL file generated successfully!")

    print(f"Output file: {OUTPUT_FILE}")

    print(f"Target audit logs: {TOTAL_AUDIT_LOGS}")


# ============================================================
# MAIN FUNCTION
# ============================================================

def main():

    print("=" * 65)

    print("BANKMIND AI - AUDIT LOG DATA GENERATOR")

    print("=" * 65)

    print("\nGenerating synthetic audit logs...")

    audit_logs = generate_audit_logs()

    print(f"Generated audit logs: {len(audit_logs)}")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(audit_logs)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)

    print("AUDIT LOG GENERATION COMPLETED")

    print("=" * 65)


# ============================================================
# APPLICATION ENTRY POINT
# ============================================================

if __name__ == "__main__":
    main()
