
import random
import json
from pathlib import Path

# ============================================================
# BANKMIND AI - NOTIFICATION DATA GENERATOR
# ============================================================

TOTAL_NOTIFICATIONS = 300

TOTAL_CUSTOMERS = 100
TOTAL_USERS = 10

CUSTOMER_NOTIFICATIONS = 250
EMPLOYEE_NOTIFICATIONS = 50

random.seed(42)

OUTPUT_FILE = Path(__file__).with_name(
    "seed_notifications.sql"
)

# ============================================================
# NOTIFICATION CONFIGURATION
# ============================================================

NOTIFICATION_TYPES = [
    "TRANSACTION",
    "LOAN",
    "EMI",
    "ACCOUNT",
    "SECURITY",
    "AI_INSIGHT",
    "SYSTEM"
]

PRIORITIES = [
    "LOW",
    "MEDIUM",
    "HIGH",
    "URGENT"
]

PRIORITY_WEIGHTS = [20, 50, 25, 5]

CHANNELS = [
    "IN_APP",
    "EMAIL",
    "SMS",
    "PUSH"
]

NOTIFICATION_STATUSES = [
    "PENDING",
    "SENT",
    "READ",
    "FAILED",
    "CANCELLED"
]

STATUS_WEIGHTS = [10, 55, 25, 7, 3]

# ============================================================
# NOTIFICATION CONTENT
# ============================================================

NOTIFICATION_CONTENT = {

    "TRANSACTION": [
        (
            "Transaction Successful",
            "Your banking transaction has been completed successfully."
        ),
        (
            "Transaction Alert",
            "A transaction has been recorded in your bank account."
        ),
        (
            "Fund Transfer Update",
            "Your fund transfer request has been processed."
        ),
        (
            "Deposit Confirmation",
            "Your account deposit has been recorded successfully."
        )
    ],

    "LOAN": [
        (
            "Loan Application Received",
            "Your loan application has been received successfully."
        ),
        (
            "Loan Application Update",
            "There is an update regarding your loan application."
        ),
        (
            "Loan Approval Notification",
            "Your loan application has been approved."
        ),
        (
            "Loan Status Update",
            "Your loan status has been updated."
        )
    ],

    "EMI": [
        (
            "Upcoming EMI Reminder",
            "Your upcoming EMI payment is approaching."
        ),
        (
            "EMI Payment Confirmation",
            "Your EMI payment has been recorded."
        ),
        (
            "EMI Due Reminder",
            "Please ensure sufficient funds are available for your EMI."
        ),
        (
            "EMI Payment Alert",
            "Your loan installment requires your attention."
        )
    ],

    "ACCOUNT": [
        (
            "Account Update",
            "Your bank account information has been updated."
        ),
        (
            "Account Activity Alert",
            "Recent activity has been recorded in your account."
        ),
        (
            "Account Status Notification",
            "Your account status has been updated."
        ),
        (
            "Account Information",
            "Please review your latest account information."
        )
    ],

    "SECURITY": [
        (
            "Security Alert",
            "A security-related event has been detected."
        ),
        (
            "Login Activity Alert",
            "A new login activity has been recorded."
        ),
        (
            "Password Security Reminder",
            "Please keep your banking credentials secure."
        ),
        (
            "Account Security Notification",
            "Please review your recent account security activity."
        )
    ],

    "AI_INSIGHT": [
        (
            "AI Banking Insight",
            "Your account activity has been analyzed by BankMind AI."
        ),
        (
            "Spending Pattern Insight",
            "An interesting pattern has been identified in your spending."
        ),
        (
            "Financial Activity Summary",
            "Your recent financial activity is ready for review."
        ),
        (
            "AI Risk Insight",
            "An unusual financial activity pattern requires review."
        )
    ],

    "SYSTEM": [
        (
            "System Maintenance Notice",
            "Scheduled banking system maintenance information."
        ),
        (
            "System Notification",
            "There is an important update from the banking system."
        ),
        (
            "Service Update",
            "Banking services have received a system update."
        ),
        (
            "Platform Information",
            "Please review the latest banking platform information."
        )
    ]
}

# ============================================================
# RELATED ENTITY CONFIGURATION
# ============================================================

RELATED_ENTITY_TYPES = {
    "TRANSACTION": "TRANSACTION",
    "LOAN": "LOAN",
    "EMI": "LOAN_REPAYMENT",
    "ACCOUNT": "ACCOUNT",
    "SECURITY": "USER",
    "AI_INSIGHT": "CUSTOMER",
    "SYSTEM": None
}

# ============================================================
# GENERATION FUNCTIONS
# ============================================================

def generate_notification_content(notification_type):

    return random.choice(
        NOTIFICATION_CONTENT[notification_type]
    )


def generate_priority():

    return random.choices(
        PRIORITIES,
        weights=PRIORITY_WEIGHTS,
        k=1
    )[0]


def generate_status():

    return random.choices(
        NOTIFICATION_STATUSES,
        weights=STATUS_WEIGHTS,
        k=1
    )[0]


def generate_channel():

    return random.choice(CHANNELS)


def generate_metadata(notification_type, priority):

    metadata = {
        "source": "BankMind AI",
        "generated": True,
        "notification_category": notification_type,
        "priority": priority,
        "environment": "SYNTHETIC_TEST_DATA"
    }

    return json.dumps(metadata)


def generate_related_entity(notification_type):

    entity_type = RELATED_ENTITY_TYPES[notification_type]

    if entity_type is None:
        return None, None

    entity_id = str(random.randint(1, 500))

    return entity_type, entity_id


# ============================================================
# CUSTOMER NOTIFICATION GENERATION
# ============================================================

def generate_customer_notifications():

    notifications = []

    for index in range(CUSTOMER_NOTIFICATIONS):

        notification_type = random.choice(
            NOTIFICATION_TYPES
        )

        title, message = generate_notification_content(
            notification_type
        )

        priority = generate_priority()

        status = generate_status()

        channel = generate_channel()

        related_type, related_id = generate_related_entity(
            notification_type
        )

        notification = {
            "recipient_type": "CUSTOMER",
            "recipient_offset": index % TOTAL_CUSTOMERS,
            "notification_type": notification_type,
            "title": title,
            "message": message,
            "priority": priority,
            "channel": channel,
            "notification_status": status,
            "related_entity_type": related_type,
            "related_entity_id": related_id,
            "metadata": generate_metadata(
                notification_type,
                priority
            )
        }

        notifications.append(notification)

    return notifications


# ============================================================
# EMPLOYEE NOTIFICATION GENERATION
# ============================================================

def generate_employee_notifications():

    notifications = []

    employee_notification_types = [
        "SECURITY",
        "AI_INSIGHT",
        "SYSTEM",
        "LOAN",
        "TRANSACTION"
    ]

    for index in range(EMPLOYEE_NOTIFICATIONS):

        notification_type = random.choice(
            employee_notification_types
        )

        title, message = generate_notification_content(
            notification_type
        )

        priority = generate_priority()

        status = generate_status()

        channel = generate_channel()

        related_type, related_id = generate_related_entity(
            notification_type
        )

        notification = {
            "recipient_type": "EMPLOYEE",
            "recipient_offset": index % TOTAL_USERS,
            "notification_type": notification_type,
            "title": title,
            "message": message,
            "priority": priority,
            "channel": channel,
            "notification_status": status,
            "related_entity_type": related_type,
            "related_entity_id": related_id,
            "metadata": generate_metadata(
                notification_type,
                priority
            )
        }

        notifications.append(notification)

    return notifications


# ============================================================
# GENERATE COMPLETE NOTIFICATION DATASET
# ============================================================

def generate_notifications():

    notifications = []

    notifications.extend(
        generate_customer_notifications()
    )

    notifications.extend(
        generate_employee_notifications()
    )

    random.shuffle(notifications)

    return notifications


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

def generate_sql(notifications):

    sql_lines = [
        "-- BankMind AI Notification Seed Data",
        "-- 300 Synthetic Notification Records",
        "-- 250 Customer and 50 Employee Notifications",
        "",
        "USE bankmind_ai;",
        "",
        "START TRANSACTION;",
        ""
    ]

    for notification in notifications:

        if notification["recipient_type"] == "CUSTOMER":

            customer_offset = notification["recipient_offset"]

            customer_id_sql = f"""
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET {customer_offset}
)
"""

            user_id_sql = "NULL"

        else:

            user_offset = notification["recipient_offset"]

            customer_id_sql = "NULL"

            user_id_sql = f"""
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET {user_offset}
)
"""

        status = notification["notification_status"]

        # Use CURRENT_TIMESTAMP for sent notifications.
        # This ensures sent_at is not earlier than created_at.
        if status in ["SENT", "READ"]:
            sent_at_sql = "CURRENT_TIMESTAMP"
        else:
            sent_at_sql = "NULL"

        # A READ notification must have both sent_at and read_at.
        if status == "READ":
            read_at_sql = "CURRENT_TIMESTAMP"
        else:
            read_at_sql = "NULL"

        # PENDING notifications receive a future schedule.
        if status == "PENDING":

            future_days = random.randint(1, 7)

            scheduled_at_sql = (
                f"DATE_ADD(CURRENT_TIMESTAMP, "
                f"INTERVAL {future_days} DAY)"
            )

        else:
            scheduled_at_sql = "NULL"

        sql = f"""
INSERT INTO notifications (
    customer_id,
    user_id,
    notification_type,
    title,
    message,
    priority,
    channel,
    notification_status,
    related_entity_type,
    related_entity_id,
    metadata,
    scheduled_at,
    sent_at,
    read_at
)
VALUES (
    {customer_id_sql},
    {user_id_sql},
    {sql_value(notification["notification_type"])},
    {sql_value(notification["title"])},
    {sql_value(notification["message"])},
    {sql_value(notification["priority"])},
    {sql_value(notification["channel"])},
    {sql_value(status)},
    {sql_value(notification["related_entity_type"])},
    {sql_value(notification["related_entity_id"])},
    {sql_value(notification["metadata"])},
    {scheduled_at_sql},
    {sent_at_sql},
    {read_at_sql}
);
"""

        sql_lines.append(sql)

    sql_lines.extend([
        "",
        "COMMIT;",
        "",
        "-- End of notification seed data"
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

    print("\nNotification SQL file generated successfully!")

    print(f"Output file: {OUTPUT_FILE}")

    print(f"Target notifications: {TOTAL_NOTIFICATIONS}")

    print(f"Customer notifications: {CUSTOMER_NOTIFICATIONS}")

    print(f"Employee notifications: {EMPLOYEE_NOTIFICATIONS}")


# ============================================================
# MAIN FUNCTION
# ============================================================

def main():

    print("=" * 65)

    print("BANKMIND AI - NOTIFICATION DATA GENERATOR")

    print("=" * 65)

    print("\nGenerating synthetic notifications...")

    notifications = generate_notifications()

    print(f"Generated notifications: {len(notifications)}")

    print("\nGenerating MySQL INSERT statements...")

    sql_content = generate_sql(notifications)

    save_sql_file(sql_content)

    print("\n" + "=" * 65)

    print("NOTIFICATION GENERATION COMPLETED")

    print("=" * 65)


# ============================================================
# APPLICATION ENTRY POINT
# ============================================================

if __name__ == "__main__":
    main()
