-- BankMind AI Notification Seed Data
-- 300 Synthetic Notification Records
-- 250 Customer and 50 Employee Notifications

USE bankmind_ai;

START TRANSACTION;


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'LOW',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '72',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 72
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'MEDIUM',
    'IN_APP',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'SMS',
    'PENDING',
    'CUSTOMER',
    '114',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 4 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'SMS',
    'SENT',
    'ACCOUNT',
    '88',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '143',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 80
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'MEDIUM',
    'SMS',
    'SENT',
    'ACCOUNT',
    '359',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '258',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '438',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 85
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'LOW',
    'PUSH',
    'FAILED',
    'ACCOUNT',
    '26',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'HIGH',
    'EMAIL',
    'PENDING',
    'TRANSACTION',
    '419',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 7 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 68
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'MEDIUM',
    'IN_APP',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'MEDIUM',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'HIGH',
    'SMS',
    'SENT',
    'USER',
    '56',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'HIGH',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '182',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'LOW',
    'SMS',
    'SENT',
    'LOAN',
    '434',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 80
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '48',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'HIGH',
    'PUSH',
    'SENT',
    'CUSTOMER',
    '494',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '303',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'HIGH',
    'SMS',
    'SENT',
    'CUSTOMER',
    '347',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'USER',
    '321',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '470',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'SMS',
    'PENDING',
    'TRANSACTION',
    '320',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 1 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'HIGH',
    'IN_APP',
    'PENDING',
    'USER',
    '315',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 3 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)
,
    NULL,
    'EMI',
    'Upcoming EMI Reminder',
    'Your upcoming EMI payment is approaching.',
    'URGENT',
    'SMS',
    'SENT',
    'LOAN_REPAYMENT',
    '32',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 87
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'URGENT',
    'PUSH',
    'READ',
    'ACCOUNT',
    '426',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 75
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'HIGH',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 89
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'HIGH',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '321',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'HIGH',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '89',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'HIGH',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '198',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 67
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'HIGH',
    'IN_APP',
    'FAILED',
    'LOAN',
    '241',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'HIGH',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'SMS',
    'SENT',
    'CUSTOMER',
    '394',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'SMS',
    'SENT',
    'CUSTOMER',
    '10',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 52
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '314',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'HIGH',
    'IN_APP',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'LOW',
    'EMAIL',
    'SENT',
    'LOAN',
    '99',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'HIGH',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '218',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'USER',
    '444',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'LOW',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '150',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'URGENT',
    'EMAIL',
    'SENT',
    'ACCOUNT',
    '66',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 59
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'HIGH',
    'SMS',
    'READ',
    'TRANSACTION',
    '479',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 52
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'LOAN',
    '390',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 98
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'HIGH',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '319',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'IN_APP',
    'FAILED',
    'CUSTOMER',
    '461',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 54
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'LOW',
    'EMAIL',
    'SENT',
    'LOAN',
    '140',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'PUSH',
    'FAILED',
    'LOAN',
    '239',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'PUSH',
    'READ',
    'TRANSACTION',
    '445',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 83
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'HIGH',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '125',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'LOAN',
    '389',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 55
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'HIGH',
    'SMS',
    'SENT',
    'LOAN_REPAYMENT',
    '259',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'LOW',
    'PUSH',
    'READ',
    'TRANSACTION',
    '306',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'LOW',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '134',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'LOAN_REPAYMENT',
    '307',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'HIGH',
    'SMS',
    'SENT',
    'CUSTOMER',
    '123',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 55
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'LOAN',
    '116',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'HIGH',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '57',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'SMS',
    'SENT',
    'USER',
    '36',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 56
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'HIGH',
    'IN_APP',
    'READ',
    'ACCOUNT',
    '325',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'LOW',
    'SMS',
    'SENT',
    'LOAN',
    '41',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'LOW',
    'IN_APP',
    'FAILED',
    'TRANSACTION',
    '370',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'HIGH',
    'IN_APP',
    'FAILED',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'CUSTOMER',
    '303',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 68
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '496',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'HIGH',
    'SMS',
    'SENT',
    'TRANSACTION',
    '344',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'HIGH',
    'SMS',
    'PENDING',
    'USER',
    '235',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 3 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '345',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'HIGH',
    'PUSH',
    'SENT',
    'LOAN',
    '258',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 96
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'MEDIUM',
    'EMAIL',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'LOW',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'HIGH',
    'IN_APP',
    'FAILED',
    'TRANSACTION',
    '375',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 97
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'HIGH',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '190',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'LOW',
    'PUSH',
    'FAILED',
    'CUSTOMER',
    '357',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'SMS',
    'READ',
    'USER',
    '300',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'LOW',
    'IN_APP',
    'READ',
    'USER',
    '224',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'USER',
    '377',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'LOW',
    'IN_APP',
    'SENT',
    'ACCOUNT',
    '288',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 93
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'LOW',
    'IN_APP',
    'SENT',
    'ACCOUNT',
    '318',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    'EMI',
    'EMI Payment Alert',
    'Your loan installment requires your attention.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN_REPAYMENT',
    '203',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 84
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'HIGH',
    'IN_APP',
    'READ',
    'LOAN',
    '399',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'URGENT',
    'SMS',
    'SENT',
    'CUSTOMER',
    '433',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'HIGH',
    'PUSH',
    'SENT',
    'USER',
    '204',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 63
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'URGENT',
    'EMAIL',
    'READ',
    'USER',
    '443',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 90
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'LOAN',
    '140',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'HIGH',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '79',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 99
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'SMS',
    'FAILED',
    'TRANSACTION',
    '17',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'LOAN',
    '189',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 71
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'URGENT',
    'PUSH',
    'READ',
    'CUSTOMER',
    '51',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'LOAN',
    '497',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 99
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'HIGH',
    'IN_APP',
    'SENT',
    'USER',
    '43',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'SMS',
    'SENT',
    'CUSTOMER',
    '192',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'LOW',
    'IN_APP',
    'SENT',
    'USER',
    '200',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)
,
    NULL,
    'EMI',
    'EMI Payment Alert',
    'Your loan installment requires your attention.',
    'LOW',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '162',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'URGENT',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '189',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'LOAN',
    '383',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'EMAIL',
    'FAILED',
    'ACCOUNT',
    '351',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'HIGH',
    'IN_APP',
    'FAILED',
    'CUSTOMER',
    '151',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 76
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'USER',
    '131',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'HIGH',
    'PUSH',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'HIGH',
    'SMS',
    'READ',
    'CUSTOMER',
    '478',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'LOW',
    'SMS',
    'PENDING',
    'LOAN',
    '241',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 6 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '370',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)
,
    NULL,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'HIGH',
    'SMS',
    'SENT',
    'LOAN',
    '225',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'LOW',
    'PUSH',
    'PENDING',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 1 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'URGENT',
    'EMAIL',
    'READ',
    'TRANSACTION',
    '447',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 71
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'PUSH',
    'READ',
    'TRANSACTION',
    '311',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 65
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'ACCOUNT',
    '196',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'MEDIUM',
    'IN_APP',
    'PENDING',
    'USER',
    '215',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 4 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 97
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '173',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'HIGH',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'LOW',
    'IN_APP',
    'SENT',
    'USER',
    '180',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'LOW',
    'SMS',
    'SENT',
    'ACCOUNT',
    '398',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'MEDIUM',
    'SMS',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 93
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'USER',
    '200',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '150',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'HIGH',
    'EMAIL',
    'PENDING',
    'LOAN_REPAYMENT',
    '119',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 5 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '213',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 54
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'LOW',
    'EMAIL',
    'CANCELLED',
    'CUSTOMER',
    '364',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'LOW',
    'SMS',
    'SENT',
    'USER',
    '472',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'LOW',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '302',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'IN_APP',
    'FAILED',
    'CUSTOMER',
    '233',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)
,
    NULL,
    'EMI',
    'EMI Payment Alert',
    'Your loan installment requires your attention.',
    'LOW',
    'SMS',
    'FAILED',
    'LOAN_REPAYMENT',
    '123',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 59
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'LOW',
    'EMAIL',
    'READ',
    'TRANSACTION',
    '280',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 61
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'HIGH',
    'IN_APP',
    'READ',
    'LOAN_REPAYMENT',
    '461',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 61
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'HIGH',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'LOW',
    'PUSH',
    'SENT',
    'USER',
    '55',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'LOW',
    'EMAIL',
    'SENT',
    'USER',
    '393',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'HIGH',
    'IN_APP',
    'READ',
    'TRANSACTION',
    '221',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'LOW',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'HIGH',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '173',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'LOW',
    'EMAIL',
    'SENT',
    'ACCOUNT',
    '257',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'URGENT',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '400',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'MEDIUM',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'MEDIUM',
    'SMS',
    'READ',
    'USER',
    '181',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 58
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '443',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'HIGH',
    'PUSH',
    'READ',
    'TRANSACTION',
    '294',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'SMS',
    'READ',
    'TRANSACTION',
    '231',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '241',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'LOAN',
    '311',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 67
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'HIGH',
    'EMAIL',
    'READ',
    'LOAN_REPAYMENT',
    '13',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '84',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 65
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'MEDIUM',
    'SMS',
    'PENDING',
    'ACCOUNT',
    '446',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 3 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'MEDIUM',
    'SMS',
    'READ',
    'ACCOUNT',
    '296',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'LOW',
    'SMS',
    'SENT',
    'CUSTOMER',
    '360',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'LOW',
    'IN_APP',
    'SENT',
    'LOAN_REPAYMENT',
    '392',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 86
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'HIGH',
    'EMAIL',
    'SENT',
    'USER',
    '411',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '225',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 88
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'HIGH',
    'PUSH',
    'SENT',
    'USER',
    '496',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'MEDIUM',
    'SMS',
    'READ',
    'LOAN_REPAYMENT',
    '211',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 51
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'USER',
    '28',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'LOW',
    'IN_APP',
    'SENT',
    'ACCOUNT',
    '297',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 78
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'LOW',
    'SMS',
    'FAILED',
    'USER',
    '328',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'URGENT',
    'IN_APP',
    'READ',
    'CUSTOMER',
    '446',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '283',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 57
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '242',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'HIGH',
    'SMS',
    'SENT',
    'TRANSACTION',
    '221',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'LOW',
    'SMS',
    'SENT',
    'TRANSACTION',
    '417',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'IN_APP',
    'PENDING',
    'CUSTOMER',
    '10',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 7 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'LOW',
    'IN_APP',
    'READ',
    'LOAN',
    '222',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 62
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '478',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 50
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'LOW',
    'IN_APP',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'URGENT',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'IN_APP',
    'CANCELLED',
    'ACCOUNT',
    '349',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 72
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'SMS',
    'SENT',
    'USER',
    '23',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 75
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '255',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'SMS',
    'READ',
    'LOAN',
    '315',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'HIGH',
    'IN_APP',
    'CANCELLED',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 82
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'LOW',
    'IN_APP',
    'CANCELLED',
    'LOAN',
    '234',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'ACCOUNT',
    '85',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'URGENT',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '147',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'SMS',
    'FAILED',
    'ACCOUNT',
    '208',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'HIGH',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'HIGH',
    'SMS',
    'READ',
    'USER',
    '406',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'LOW',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)
,
    NULL,
    'EMI',
    'Upcoming EMI Reminder',
    'Your upcoming EMI payment is approaching.',
    'MEDIUM',
    'SMS',
    'FAILED',
    'LOAN_REPAYMENT',
    '109',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'SMS',
    'CANCELLED',
    'TRANSACTION',
    '358',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'HIGH',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '408',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)
,
    NULL,
    'EMI',
    'Upcoming EMI Reminder',
    'Your upcoming EMI payment is approaching.',
    'LOW',
    'PUSH',
    'PENDING',
    'LOAN_REPAYMENT',
    '270',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 6 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'TRANSACTION',
    '483',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 50
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '443',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '491',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'TRANSACTION',
    '232',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'HIGH',
    'IN_APP',
    'SENT',
    'USER',
    '326',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '180',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'LOW',
    'SMS',
    'READ',
    'TRANSACTION',
    '44',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'HIGH',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '226',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'LOW',
    'PUSH',
    'SENT',
    'CUSTOMER',
    '219',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'LOW',
    'PUSH',
    'READ',
    'USER',
    '269',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'HIGH',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 64
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'LOW',
    'PUSH',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'HIGH',
    'EMAIL',
    'READ',
    'USER',
    '488',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    'SECURITY',
    'Login Activity Alert',
    'A new login activity has been recorded.',
    'MEDIUM',
    'IN_APP',
    'PENDING',
    'USER',
    '118',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 7 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'LOW',
    'IN_APP',
    'PENDING',
    'USER',
    '79',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 6 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'URGENT',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'HIGH',
    'EMAIL',
    'FAILED',
    'CUSTOMER',
    '430',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'HIGH',
    'IN_APP',
    'SENT',
    'USER',
    '396',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'TRANSACTION',
    '289',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'USER',
    '306',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '284',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 84
)
,
    NULL,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'USER',
    '322',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 83
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '143',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 79
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'ACCOUNT',
    '338',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'ACCOUNT',
    '203',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '20',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 56
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'HIGH',
    'EMAIL',
    'PENDING',
    'TRANSACTION',
    '143',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 6 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'MEDIUM',
    'SMS',
    'SENT',
    'CUSTOMER',
    '233',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'TRANSACTION',
    '169',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'USER',
    '369',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'HIGH',
    'PUSH',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'MEDIUM',
    'SMS',
    'SENT',
    'CUSTOMER',
    '417',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'HIGH',
    'SMS',
    'SENT',
    'TRANSACTION',
    '225',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'SECURITY',
    'Password Security Reminder',
    'Please keep your banking credentials secure.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'USER',
    '215',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'HIGH',
    'IN_APP',
    'READ',
    'LOAN_REPAYMENT',
    '499',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)
,
    NULL,
    'LOAN',
    'Loan Status Update',
    'Your loan status has been updated.',
    'MEDIUM',
    'SMS',
    'SENT',
    'LOAN',
    '52',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'URGENT',
    'SMS',
    'SENT',
    'CUSTOMER',
    '54',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'HIGH',
    'EMAIL',
    'READ',
    'LOAN',
    '274',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'HIGH',
    'IN_APP',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'LOW',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '47',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 51
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '452',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'LOW',
    'SMS',
    'SENT',
    'USER',
    '11',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 57
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'LOW',
    'EMAIL',
    'SENT',
    'ACCOUNT',
    '327',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'SMS',
    'FAILED',
    'ACCOUNT',
    '482',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'HIGH',
    'PUSH',
    'PENDING',
    'ACCOUNT',
    '170',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 1 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'MEDIUM',
    'EMAIL',
    'PENDING',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 5 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'LOW',
    'SMS',
    'READ',
    'USER',
    '366',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 63
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'URGENT',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '120',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 79
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '437',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'HIGH',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'URGENT',
    'PUSH',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'URGENT',
    'EMAIL',
    'FAILED',
    'CUSTOMER',
    '86',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'MEDIUM',
    'PUSH',
    'READ',
    'ACCOUNT',
    '213',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 76
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '99',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'MEDIUM',
    'EMAIL',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 74
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'HIGH',
    'SMS',
    'FAILED',
    'ACCOUNT',
    '340',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'TRANSACTION',
    '37',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'EMAIL',
    'FAILED',
    'TRANSACTION',
    '37',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'MEDIUM',
    'SMS',
    'CANCELLED',
    'LOAN',
    '383',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 81
)
,
    NULL,
    'EMI',
    'Upcoming EMI Reminder',
    'Your upcoming EMI payment is approaching.',
    'URGENT',
    'SMS',
    'READ',
    'LOAN_REPAYMENT',
    '5',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 88
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'HIGH',
    'PUSH',
    'READ',
    'USER',
    '231',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 70
)
,
    NULL,
    'EMI',
    'EMI Payment Alert',
    'Your loan installment requires your attention.',
    'HIGH',
    'IN_APP',
    'PENDING',
    'LOAN_REPAYMENT',
    '121',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 4 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'TRANSACTION',
    '168',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'LOW',
    'EMAIL',
    'READ',
    'USER',
    '221',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 74
)
,
    NULL,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '88',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'LOAN',
    'Loan Approval Notification',
    'Your loan application has been approved.',
    'MEDIUM',
    'IN_APP',
    'READ',
    'LOAN',
    '39',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'AI_INSIGHT',
    'Financial Activity Summary',
    'Your recent financial activity is ready for review.',
    'LOW',
    'PUSH',
    'SENT',
    'CUSTOMER',
    '2',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'MEDIUM',
    'EMAIL',
    'READ',
    'ACCOUNT',
    '223',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 82
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'HIGH',
    'SMS',
    'READ',
    'USER',
    '398',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'LOAN',
    '96',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'HIGH',
    'PUSH',
    'PENDING',
    'CUSTOMER',
    '258',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 3 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)
,
    NULL,
    'ACCOUNT',
    'Account Status Notification',
    'Your account status has been updated.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'ACCOUNT',
    '143',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)
,
    NULL,
    'AI_INSIGHT',
    'AI Banking Insight',
    'Your account activity has been analyzed by BankMind AI.',
    'LOW',
    'IN_APP',
    'READ',
    'CUSTOMER',
    '128',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'MEDIUM',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 62
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'MEDIUM',
    'SMS',
    'READ',
    'LOAN_REPAYMENT',
    '400',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)
,
    NULL,
    'SYSTEM',
    'Platform Information',
    'Please review the latest banking platform information.',
    'MEDIUM',
    'IN_APP',
    'PENDING',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 6 DAY),
    NULL,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'TRANSACTION',
    '231',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'HIGH',
    'PUSH',
    'SENT',
    'USER',
    '326',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'LOW',
    'EMAIL',
    'READ',
    'CUSTOMER',
    '53',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'LOW',
    'PUSH',
    'SENT',
    'LOAN',
    '215',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'LOAN',
    '398',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'USER',
    '157',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 60
)
,
    NULL,
    'TRANSACTION',
    'Fund Transfer Update',
    'Your fund transfer request has been processed.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    'TRANSACTION',
    '22',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 98
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'PUSH',
    'READ',
    'CUSTOMER',
    '336',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'LOW',
    'EMAIL',
    'READ',
    'LOAN',
    '370',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'MEDIUM',
    'PUSH',
    'FAILED',
    'TRANSACTION',
    '210',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'HIGH',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '437',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    'EMI',
    'Upcoming EMI Reminder',
    'Your upcoming EMI payment is approaching.',
    'MEDIUM',
    'SMS',
    'PENDING',
    'LOAN_REPAYMENT',
    '206',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 7 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 58
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'HIGH',
    'PUSH',
    'SENT',
    'LOAN_REPAYMENT',
    '288',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'MEDIUM',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)
,
    NULL,
    'TRANSACTION',
    'Deposit Confirmation',
    'Your account deposit has been recorded successfully.',
    'MEDIUM',
    'SMS',
    'READ',
    'TRANSACTION',
    '257',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 60
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'HIGH',
    'SMS',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)
,
    NULL,
    'AI_INSIGHT',
    'Spending Pattern Insight',
    'An interesting pattern has been identified in your spending.',
    'MEDIUM',
    'IN_APP',
    'SENT',
    'CUSTOMER',
    '26',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'URGENT',
    'EMAIL',
    'SENT',
    'CUSTOMER',
    '416',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'SYSTEM',
    'System Maintenance Notice',
    'Scheduled banking system maintenance information.',
    'MEDIUM',
    'IN_APP',
    'READ',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 70
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'HIGH',
    'SMS',
    'SENT',
    'TRANSACTION',
    '20',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)
,
    NULL,
    'ACCOUNT',
    'Account Activity Alert',
    'Recent activity has been recorded in your account.',
    'HIGH',
    'IN_APP',
    'PENDING',
    'ACCOUNT',
    '26',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 7 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    'EMI',
    'EMI Due Reminder',
    'Please ensure sufficient funds are available for your EMI.',
    'LOW',
    'PUSH',
    'READ',
    'LOAN_REPAYMENT',
    '36',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 90
)
,
    NULL,
    'ACCOUNT',
    'Account Update',
    'Your bank account information has been updated.',
    'LOW',
    'PUSH',
    'FAILED',
    'ACCOUNT',
    '496',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 89
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'HIGH',
    'IN_APP',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'HIGH',
    'IN_APP',
    'SENT',
    'USER',
    '346',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 78
)
,
    NULL,
    'SECURITY',
    'Security Alert',
    'A security-related event has been detected.',
    'MEDIUM',
    'SMS',
    'SENT',
    'USER',
    '239',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    'EMI',
    'EMI Payment Confirmation',
    'Your EMI payment has been recorded.',
    'MEDIUM',
    'SMS',
    'SENT',
    'LOAN_REPAYMENT',
    '383',
    '{"source": "BankMind AI", "generated": true, "notification_category": "EMI", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 96
)
,
    NULL,
    'TRANSACTION',
    'Transaction Alert',
    'A transaction has been recorded in your bank account.',
    'LOW',
    'PUSH',
    'PENDING',
    'TRANSACTION',
    '60',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 5 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 85
)
,
    NULL,
    'TRANSACTION',
    'Transaction Successful',
    'Your banking transaction has been completed successfully.',
    'MEDIUM',
    'SMS',
    'SENT',
    'TRANSACTION',
    '375',
    '{"source": "BankMind AI", "generated": true, "notification_category": "TRANSACTION", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 87
)
,
    NULL,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'HIGH',
    'SMS',
    'READ',
    'LOAN',
    '272',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    'ACCOUNT',
    'Account Information',
    'Please review your latest account information.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'ACCOUNT',
    '331',
    '{"source": "BankMind AI", "generated": true, "notification_category": "ACCOUNT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'PUSH',
    'SENT',
    'CUSTOMER',
    '125',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 64
)
,
    NULL,
    'LOAN',
    'Loan Application Update',
    'There is an update regarding your loan application.',
    'HIGH',
    'SMS',
    'PENDING',
    'LOAN',
    '401',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    DATE_ADD(CURRENT_TIMESTAMP, INTERVAL 5 DAY),
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)
,
    NULL,
    'SECURITY',
    'Account Security Notification',
    'Please review your recent account security activity.',
    'HIGH',
    'EMAIL',
    'SENT',
    'USER',
    '71',
    '{"source": "BankMind AI", "generated": true, "notification_category": "SECURITY", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)
,
    NULL,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'LOW',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'LOW',
    'EMAIL',
    'FAILED',
    'CUSTOMER',
    '187',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)
,
    NULL,
    'AI_INSIGHT',
    'AI Risk Insight',
    'An unusual financial activity pattern requires review.',
    'MEDIUM',
    'PUSH',
    'FAILED',
    'CUSTOMER',
    '74',
    '{"source": "BankMind AI", "generated": true, "notification_category": "AI_INSIGHT", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    NULL,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 81
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'MEDIUM',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "MEDIUM", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'SYSTEM',
    'Service Update',
    'Banking services have received a system update.',
    'LOW',
    'PUSH',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "LOW", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 86
)
,
    NULL,
    'LOAN',
    'Loan Application Received',
    'Your loan application has been received successfully.',
    'HIGH',
    'PUSH',
    'SENT',
    'LOAN',
    '90',
    '{"source": "BankMind AI", "generated": true, "notification_category": "LOAN", "priority": "HIGH", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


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
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)
,
    NULL,
    'SYSTEM',
    'System Notification',
    'There is an important update from the banking system.',
    'URGENT',
    'EMAIL',
    'SENT',
    NULL,
    NULL,
    '{"source": "BankMind AI", "generated": true, "notification_category": "SYSTEM", "priority": "URGENT", "environment": "SYNTHETIC_TEST_DATA"}',
    NULL,
    CURRENT_TIMESTAMP,
    NULL
);


COMMIT;

-- End of notification seed data