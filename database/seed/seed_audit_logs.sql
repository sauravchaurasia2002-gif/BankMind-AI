-- BankMind AI Audit Log Seed Data
-- 500 Synthetic Audit Log Records

USE bankmind_ai;

START TRANSACTION;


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '32',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000001',
    '2026-04-08 10:44:46'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '76',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000002',
    '2025-09-16 14:40:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '1',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000003',
    '2025-04-27 08:35:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '36',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000004',
    '2026-11-16 10:00:49'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '491',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000005',
    '2025-12-13 12:06:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '5',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000006',
    '2026-10-08 23:05:58'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '71',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000007',
    '2026-01-25 16:56:18'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'USER_LOGOUT',
    'USER',
    '4',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000008',
    '2026-01-30 12:55:17'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '59',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000009',
    '2025-02-10 02:32:36'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000010',
    '2025-03-08 16:42:28'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CARD_ACTIVATED',
    'CARD',
    '98',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000011',
    '2026-02-18 16:31:29'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGOUT',
    'USER',
    '4',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000012',
    '2026-10-21 04:20:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '436',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000013',
    '2025-01-19 21:39:00'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '382',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000014',
    '2025-04-26 20:12:11'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '93',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000015',
    '2026-04-12 10:47:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '20',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000016',
    '2025-02-18 10:00:06'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '153',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000017',
    '2025-07-30 20:33:43'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '88',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000018',
    '2025-05-22 06:06:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '117',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000019',
    '2026-11-19 06:14:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '5',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000020',
    '2025-02-05 21:20:35'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '100',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000021',
    '2026-11-21 18:01:11'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '31',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000022',
    '2026-09-24 07:03:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '98',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000023',
    '2025-05-26 11:14:52'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '68',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000024',
    '2025-03-11 00:25:14'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '52',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000025',
    '2025-01-03 16:09:55'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '32',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000026',
    '2026-04-06 13:29:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '29',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000027',
    '2026-11-15 13:14:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '146',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000028',
    '2025-06-14 07:09:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '74',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000029',
    '2025-07-26 06:58:45'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '13',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000030',
    '2025-01-17 00:07:57'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000031',
    '2026-09-21 01:10:03'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '99',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000032',
    '2026-05-11 20:18:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'CARD_ACTIVATED',
    'CARD',
    '64',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000033',
    '2026-09-05 23:41:33'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'USER_LOGIN',
    'USER',
    '2',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000034',
    '2026-03-25 09:46:17'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'USER_LOGOUT',
    'USER',
    '3',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000035',
    '2025-10-30 15:44:53'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '55',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000036',
    '2024-12-08 19:35:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '496',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000037',
    '2026-09-23 18:44:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGOUT',
    'USER',
    '1',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000038',
    '2025-04-02 22:28:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '24',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000039',
    '2026-09-12 18:09:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '297',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000040',
    '2025-03-24 14:22:46'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '67',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000041',
    '2026-01-03 06:19:56'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '77',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000042',
    '2025-08-11 04:18:54'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '13',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000043',
    '2026-09-07 20:15:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '32',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000044',
    '2025-11-09 05:27:02'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '9',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000045',
    '2026-11-13 19:38:03'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '15',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000046',
    '2026-08-04 19:41:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '417',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000047',
    '2024-12-18 16:44:05'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'USER_LOGOUT',
    'USER',
    '2',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000048',
    '2025-02-11 00:24:17'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '68',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000049',
    '2026-06-09 23:44:23'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '89',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000050',
    '2026-06-22 19:57:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CARD_BLOCKED',
    'CARD',
    '33',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000051',
    '2026-10-11 04:36:11'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '342',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000052',
    '2026-08-09 02:56:58'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '3',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000053',
    '2026-03-25 09:54:36'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '86',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000054',
    '2025-09-27 06:47:28'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '10',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000055',
    '2025-07-29 07:43:41'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '13',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000056',
    '2025-01-16 08:47:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '45',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000057',
    '2025-02-03 21:16:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '34',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000058',
    '2026-05-23 18:41:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '187',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000059',
    '2026-01-04 23:56:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '131',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000060',
    '2026-10-07 23:57:01'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '187',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000061',
    '2025-09-07 13:16:44'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '65',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000062',
    '2026-01-10 00:57:27'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '50',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000063',
    '2025-09-18 02:01:20'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '141',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000064',
    '2026-11-22 04:45:46'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '6',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000065',
    '2025-08-02 23:44:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '37',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000066',
    '2025-06-12 16:46:55'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '29',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000067',
    '2026-05-03 10:27:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '2',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000068',
    '2025-08-13 00:44:14'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'REPORT_GENERATED',
    'REPORT',
    '52',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000069',
    '2026-03-18 10:27:13'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'CARD_BLOCKED',
    'CARD',
    '57',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000070',
    '2026-05-25 20:58:06'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CARD_ACTIVATED',
    'CARD',
    '35',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000071',
    '2025-08-03 20:29:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '9',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000072',
    '2025-09-11 19:52:45'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'CARD_ACTIVATED',
    'CARD',
    '67',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000073',
    '2026-03-13 16:36:36'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '57',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000074',
    '2026-09-04 05:25:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '18',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000075',
    '2026-06-21 07:24:24'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'CARD_BLOCKED',
    'CARD',
    '105',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000076',
    '2025-12-18 20:04:14'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '198',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000077',
    '2025-04-03 15:06:55'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '77',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000078',
    '2025-10-19 00:34:14'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'REPORT_GENERATED',
    'REPORT',
    '29',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000079',
    '2026-02-15 23:57:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '120',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000080',
    '2026-07-14 17:10:15'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '85',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000081',
    '2026-10-26 12:46:12'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '13',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000082',
    '2026-03-01 02:01:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '72',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000083',
    '2025-09-17 06:38:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000084',
    '2026-04-06 16:09:20'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '430',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000085',
    '2026-11-01 17:12:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '28',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000086',
    '2025-08-03 06:29:49'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '100',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000087',
    '2026-06-08 04:30:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '87',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000088',
    '2025-11-03 01:23:05'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '90',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000089',
    '2026-01-17 17:57:58'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000090',
    '2025-05-26 00:13:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGIN',
    'USER',
    '7',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000091',
    '2025-07-09 11:59:02'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '112',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000092',
    '2026-05-25 20:49:49'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'REPORT_GENERATED',
    'REPORT',
    '60',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000093',
    '2025-09-01 18:15:19'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '58',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000094',
    '2026-03-17 22:54:25'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'USER_LOGIN',
    'USER',
    '8',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000095',
    '2025-12-25 09:12:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '573',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000096',
    '2025-03-22 05:46:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '31',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000097',
    '2025-10-01 22:02:17'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'CARD_ACTIVATED',
    'CARD',
    '5',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000098',
    '2026-08-19 05:06:49'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '48',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000099',
    '2025-07-25 19:40:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '721',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000100',
    '2024-12-02 23:18:22'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '162',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000101',
    '2026-07-22 20:18:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '93',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000102',
    '2025-03-28 20:43:30'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '30',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000103',
    '2025-11-18 09:17:36'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '6',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000104',
    '2026-09-27 19:40:46'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '2',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000105',
    '2025-04-14 05:28:27'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'USER_LOGOUT',
    'USER',
    '5',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000106',
    '2025-07-21 11:40:22'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '81',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000107',
    '2024-12-20 13:52:29'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '32',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000108',
    '2026-07-23 19:30:28'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '398',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000109',
    '2025-06-05 01:58:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'CARD_BLOCKED',
    'CARD',
    '79',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000110',
    '2025-04-18 17:12:56'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '321',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000111',
    '2026-04-20 06:11:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '10',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000112',
    '2026-11-20 00:57:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '148',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000113',
    '2024-11-29 05:31:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '81',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000114',
    '2025-03-29 08:37:27'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '19',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000115',
    '2026-09-10 13:39:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '57',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000116',
    '2026-07-17 22:45:42'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '70',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000117',
    '2025-07-04 23:53:18'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '1237',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000118',
    '2026-03-11 14:53:05'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '3',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000119',
    '2025-01-03 06:00:50'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'REPORT_GENERATED',
    'REPORT',
    '67',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000120',
    '2025-01-23 23:43:32'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '8',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000121',
    '2026-08-20 22:42:50'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '85',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000122',
    '2025-09-26 21:47:13'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '8',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000123',
    '2026-08-24 04:22:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '1',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000124',
    '2025-01-17 20:04:17'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '160',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000125',
    '2025-06-29 17:03:22'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '74',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000126',
    '2025-08-30 22:10:43'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '364',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000127',
    '2026-06-13 04:30:45'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '431',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000128',
    '2026-07-28 23:01:33'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '91',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000129',
    '2026-02-16 00:41:56'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'CARD_ACTIVATED',
    'CARD',
    '142',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000130',
    '2026-06-27 01:51:38'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '36',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000131',
    '2025-09-24 03:27:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '93',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000132',
    '2026-01-20 18:27:24'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '62',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000133',
    '2025-12-16 19:43:55'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '358',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000134',
    '2026-03-22 19:00:29'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000135',
    '2025-07-26 01:56:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '129',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000136',
    '2025-03-28 03:44:20'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '68',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000137',
    '2025-08-12 15:16:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '61',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000138',
    '2026-02-24 03:30:00'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '49',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000139',
    '2025-02-18 22:03:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '324',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000140',
    '2024-12-22 05:21:48'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000141',
    '2025-08-25 09:46:10'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '115',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000142',
    '2026-01-26 02:46:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CARD_BLOCKED',
    'CARD',
    '145',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000143',
    '2024-12-24 09:16:15'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '4',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000144',
    '2025-06-30 18:35:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'CARD_ACTIVATED',
    'CARD',
    '66',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000145',
    '2025-01-09 15:29:04'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '19',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000146',
    '2025-08-27 03:14:42'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '59',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000147',
    '2026-01-17 08:34:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '46',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000148',
    '2025-04-13 05:03:15'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '2',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000149',
    '2025-04-22 14:02:27'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '311',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000150',
    '2025-11-27 07:51:10'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000151',
    '2025-02-17 16:17:38'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '47',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000152',
    '2026-07-11 12:32:42'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '68',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000153',
    '2025-05-19 02:30:22'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '62',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000154',
    '2026-01-24 03:29:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '58',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000155',
    '2024-12-30 01:21:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'USER_LOGIN',
    'USER',
    '5',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000156',
    '2025-05-22 11:19:36'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '49',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000157',
    '2025-02-07 02:18:06'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '42',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000158',
    '2026-04-09 16:14:46'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '7',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000159',
    '2026-07-26 10:44:15'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '13',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000160',
    '2026-03-26 20:15:18'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CARD_BLOCKED',
    'CARD',
    '40',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000161',
    '2025-09-23 15:58:54'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000162',
    '2026-04-13 23:41:00'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '140',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000163',
    '2025-01-31 02:46:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CARD_ACTIVATED',
    'CARD',
    '24',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000164',
    '2025-01-13 08:06:14'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '499',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000165',
    '2026-07-16 19:16:15'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '301',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000166',
    '2026-04-15 07:20:36'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGIN',
    'USER',
    '5',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000167',
    '2026-06-27 11:05:37'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'USER_LOGIN',
    'USER',
    '3',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000168',
    '2026-11-07 02:47:00'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '68',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000169',
    '2026-09-30 11:12:41'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'REPORT_GENERATED',
    'REPORT',
    '58',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000170',
    '2025-11-16 21:08:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '1',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000171',
    '2025-01-16 20:50:28'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'USER_LOGOUT',
    'USER',
    '8',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000172',
    '2025-10-07 00:18:23'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '11',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000173',
    '2025-12-27 17:40:45'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '10',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000174',
    '2025-05-10 03:59:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '78',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000175',
    '2025-09-08 12:12:56'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '221',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000176',
    '2025-08-17 07:30:26'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'CARD_BLOCKED',
    'CARD',
    '25',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000177',
    '2026-01-06 00:17:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'REPORT_GENERATED',
    'REPORT',
    '9',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000178',
    '2026-08-21 12:43:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '143',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000179',
    '2026-09-21 18:28:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CARD_BLOCKED',
    'CARD',
    '91',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000180',
    '2025-01-10 00:25:40'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '46',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000181',
    '2026-08-07 18:47:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '434',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000182',
    '2026-08-04 03:04:45'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '29',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000183',
    '2025-09-08 19:24:09'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGIN',
    'USER',
    '10',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000184',
    '2025-01-18 06:05:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '719',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000185',
    '2026-11-16 09:13:18'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '19',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000186',
    '2025-02-12 14:42:37'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'CARD_ACTIVATED',
    'CARD',
    '88',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000187',
    '2026-06-14 02:21:12'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '2',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000188',
    '2026-09-30 10:09:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '57',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000189',
    '2025-01-14 00:23:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '387',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000190',
    '2025-06-16 11:40:57'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'REPORT_GENERATED',
    'REPORT',
    '68',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000191',
    '2025-01-08 04:35:50'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'USER_LOGOUT',
    'USER',
    '1',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000192',
    '2026-04-27 04:51:08'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '246',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000193',
    '2026-11-14 21:43:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '91',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000194',
    '2025-06-27 19:29:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CARD_BLOCKED',
    'CARD',
    '5',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000195',
    '2025-08-09 12:59:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '182',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000196',
    '2025-02-05 00:37:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '118',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000197',
    '2024-12-16 02:39:07'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CARD_BLOCKED',
    'CARD',
    '103',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000198',
    '2025-06-04 12:57:47'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '345',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000199',
    '2026-09-04 21:14:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '90',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000200',
    '2025-01-31 10:26:57'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '40',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000201',
    '2025-01-20 13:04:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '58',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000202',
    '2024-12-24 19:16:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '113',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000203',
    '2026-09-13 22:45:13'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000204',
    '2025-06-21 13:07:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '74',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000205',
    '2026-09-04 16:21:18'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '119',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000206',
    '2025-04-06 19:38:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '4',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000207',
    '2025-12-27 17:47:56'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CARD_ACTIVATED',
    'CARD',
    '27',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000208',
    '2025-12-06 12:45:22'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'CARD_ACTIVATED',
    'CARD',
    '135',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000209',
    '2025-06-04 17:37:27'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '105',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000210',
    '2025-12-10 18:03:29'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '87',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000211',
    '2026-02-05 06:39:06'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '75',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000212',
    '2025-01-12 10:40:38'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '22',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000213',
    '2026-01-08 19:28:36'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '83',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000214',
    '2025-01-05 00:24:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '55',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000215',
    '2025-12-07 22:07:19'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '38',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000216',
    '2026-08-10 21:20:32'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000217',
    '2025-02-28 11:03:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '3',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000218',
    '2025-08-31 14:14:09'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CARD_ACTIVATED',
    'CARD',
    '73',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000219',
    '2025-08-20 07:18:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '189',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000220',
    '2024-12-27 19:03:29'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '68',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000221',
    '2025-09-20 09:55:34'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '7',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000222',
    '2025-02-03 22:19:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '16',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000223',
    '2026-02-04 12:46:22'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '112',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000224',
    '2026-08-21 07:44:33'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'CARD_BLOCKED',
    'CARD',
    '14',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000225',
    '2025-10-12 21:32:56'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '58',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000226',
    '2026-10-25 04:13:25'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'USER_LOGOUT',
    'USER',
    '5',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000227',
    '2025-07-27 10:46:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '3',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000228',
    '2026-03-05 07:58:29'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '55',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000229',
    '2026-08-01 05:20:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CARD_BLOCKED',
    'CARD',
    '118',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000230',
    '2026-09-19 11:47:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '9',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000231',
    '2025-04-13 07:01:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '6',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000232',
    '2026-03-20 19:02:57'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '47',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000233',
    '2026-09-13 20:40:24'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '3',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000234',
    '2025-07-29 14:14:29'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'USER_LOGIN',
    'USER',
    '6',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000235',
    '2026-09-14 03:16:22'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '12',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000236',
    '2025-11-26 19:56:48'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'REPORT_GENERATED',
    'REPORT',
    '81',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000237',
    '2026-05-20 10:55:00'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'USER_LOGOUT',
    'USER',
    '4',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000238',
    '2026-10-11 04:20:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'REPORT_GENERATED',
    'REPORT',
    '33',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000239',
    '2026-10-15 16:16:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '6',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000240',
    '2026-02-16 11:17:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'CARD_ACTIVATED',
    'CARD',
    '99',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000241',
    '2025-12-10 09:01:29'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '11',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000242',
    '2025-09-14 12:57:10'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '38',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000243',
    '2026-08-09 12:54:41'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'CARD_BLOCKED',
    'CARD',
    '43',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000244',
    '2024-12-15 23:39:52'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '7',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000245',
    '2026-02-13 16:32:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '132',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000246',
    '2024-12-27 10:00:06'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'USER_LOGOUT',
    'USER',
    '3',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000247',
    '2026-09-15 07:14:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'USER_LOGOUT',
    'USER',
    '10',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000248',
    '2026-06-17 23:26:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '18',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000249',
    '2025-05-29 02:27:59'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '4',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000250',
    '2026-05-15 21:39:25'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '100',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000251',
    '2026-02-28 23:34:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '63',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000252',
    '2026-07-07 13:07:49'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '88',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000253',
    '2025-12-30 03:10:38'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '21',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000254',
    '2024-11-23 16:36:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '406',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000255',
    '2026-07-03 07:12:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '48',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000256',
    '2025-07-31 19:44:30'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '51',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000257',
    '2025-07-19 20:41:12'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '82',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000258',
    '2025-02-03 13:07:35'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '142',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000259',
    '2025-02-04 18:25:33'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '67',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000260',
    '2026-06-19 04:45:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '133',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000261',
    '2026-02-05 12:57:19'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '17',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000262',
    '2025-02-20 04:48:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '75',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000263',
    '2026-06-18 09:35:36'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '1155',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000264',
    '2026-10-11 14:47:37'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '84',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000265',
    '2026-04-20 18:59:44'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '9',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000266',
    '2026-01-29 16:27:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '59',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000267',
    '2026-09-09 13:38:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '175',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000268',
    '2025-03-11 10:35:45'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '34',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000269',
    '2025-11-07 21:04:36'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '35',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000270',
    '2025-08-19 06:48:00'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '7',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000271',
    '2026-03-13 10:00:43'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '391',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000272',
    '2026-06-11 21:41:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'REPORT_GENERATED',
    'REPORT',
    '3',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000273',
    '2026-08-22 01:30:32'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '46',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000274',
    '2026-10-04 13:59:11'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '69',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000275',
    '2026-11-14 11:54:46'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '94',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000276',
    '2026-10-07 01:14:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '37',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000277',
    '2025-10-22 21:28:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '2',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000278',
    '2026-07-14 12:18:23'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '47',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000279',
    '2026-05-02 17:53:29'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'USER_LOGOUT',
    'USER',
    '3',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000280',
    '2024-11-22 03:42:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '9',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000281',
    '2026-07-02 03:53:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '76',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000282',
    '2025-12-12 21:21:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '61',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000283',
    '2026-11-05 02:24:54'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '93',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000284',
    '2024-12-17 16:54:57'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '30',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000285',
    '2026-09-30 18:34:52'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '38',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000286',
    '2024-12-25 07:00:30'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '10',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000287',
    '2025-08-28 04:24:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CARD_BLOCKED',
    'CARD',
    '129',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000288',
    '2025-03-05 22:39:21'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '288',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000289',
    '2025-12-24 22:24:34'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CARD_ACTIVATED',
    'CARD',
    '137',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000290',
    '2025-12-06 19:56:14'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '143',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000291',
    '2025-04-30 04:57:31'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'REPORT_GENERATED',
    'REPORT',
    '41',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000292',
    '2025-07-19 03:07:37'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '49',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000293',
    '2025-12-04 10:29:37'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '114',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000294',
    '2025-01-20 06:29:23'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '72',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000295',
    '2024-12-10 05:56:14'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '125',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000296',
    '2026-10-01 20:29:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '968',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000297',
    '2026-08-12 10:49:17'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'CARD_BLOCKED',
    'CARD',
    '122',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000298',
    '2025-07-21 16:08:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '84',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000299',
    '2025-04-14 07:22:18'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'CARD_BLOCKED',
    'CARD',
    '46',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000300',
    '2026-10-16 01:22:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'USER_LOGOUT',
    'USER',
    '1',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000301',
    '2026-01-20 19:08:52'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '59',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000302',
    '2025-02-03 20:02:44'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '60',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000303',
    '2026-02-16 08:48:23'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '5',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000304',
    '2026-05-16 15:18:49'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '90',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '10.0.0.15',
    'BankMind AI Internal Service',
    'BM-REQ-000305',
    '2025-03-06 16:34:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '172',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000306',
    '2026-08-17 09:05:56'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'USER_LOGIN',
    'USER',
    '5',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000307',
    '2025-10-26 07:15:05'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '93',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000308',
    '2025-04-15 15:24:37'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '60',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000309',
    '2026-01-12 10:00:41'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '82',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000310',
    '2026-01-24 02:26:41'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'REPORT_GENERATED',
    'REPORT',
    '20',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000311',
    '2025-08-13 17:46:20'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '86',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000312',
    '2026-03-13 18:08:01'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '20',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000313',
    '2025-04-24 11:44:28'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '69',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000314',
    '2026-06-22 09:50:09'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '63',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000315',
    '2026-08-20 21:14:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CARD_BLOCKED',
    'CARD',
    '117',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000316',
    '2025-04-24 13:43:28'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'USER_LOGIN',
    'USER',
    '7',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000317',
    '2026-03-07 15:43:00'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CARD_BLOCKED',
    'CARD',
    '89',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000318',
    '2024-12-05 13:30:18'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'REPORT_GENERATED',
    'REPORT',
    '5',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000319',
    '2026-02-02 00:56:24'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '98',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000320',
    '2025-08-20 02:04:56'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '90',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000321',
    '2026-07-24 09:19:43'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'USER_LOGIN',
    'USER',
    '1',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000322',
    '2026-01-20 22:58:09'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '127',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000323',
    '2025-08-08 03:13:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'USER_LOGOUT',
    'USER',
    '7',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000324',
    '2025-03-03 15:15:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'USER_LOGOUT',
    'USER',
    '8',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000325',
    '2025-03-20 14:03:15'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '28',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000326',
    '2026-07-01 21:28:49'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '1183',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000327',
    '2025-03-20 04:09:05'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '212',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000328',
    '2026-01-19 05:48:31'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '7',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000329',
    '2025-05-01 21:46:53'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '41',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000330',
    '2024-12-09 00:40:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '61',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000331',
    '2026-04-06 04:52:37'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '53',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000332',
    '2025-04-30 20:31:48'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '162',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000333',
    '2025-08-19 02:18:58'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'USER_LOGOUT',
    'USER',
    '5',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000334',
    '2025-10-31 17:48:01'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '93',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000335',
    '2025-01-03 19:28:46'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '2',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000336',
    '2026-04-20 08:54:29'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '357',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000337',
    '2025-03-14 08:22:50'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '120',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000338',
    '2025-05-24 16:12:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'REPORT_GENERATED',
    'REPORT',
    '60',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000339',
    '2026-08-13 22:43:58'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '848',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000340',
    '2026-10-06 19:20:44'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '71',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000341',
    '2025-04-02 18:44:26'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '472',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000342',
    '2025-10-29 19:04:52'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '98',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000343',
    '2025-07-09 16:27:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '36',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000344',
    '2025-05-11 22:02:51'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '5',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000345',
    '2026-09-07 14:03:37'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '91',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000346',
    '2026-06-21 15:29:37'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '10',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000347',
    '2025-07-15 22:03:51'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'USER_LOGIN',
    'USER',
    '1',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000348',
    '2025-05-29 05:49:25'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '28',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000349',
    '2026-08-15 20:44:03'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '46',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000350',
    '2026-02-22 01:22:33'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '32',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000351',
    '2024-12-09 07:36:12'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '52',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000352',
    '2025-10-30 02:05:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '22',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000353',
    '2025-06-29 00:01:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '6',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000354',
    '2026-04-01 08:07:45'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '88',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000355',
    '2026-02-07 20:03:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGIN',
    'USER',
    '4',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000356',
    '2025-03-31 10:34:36'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '145',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000357',
    '2026-03-20 19:11:38'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '787',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000358',
    '2026-07-02 12:58:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '430',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000359',
    '2026-09-06 03:25:33'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '61',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000360',
    '2025-02-11 05:52:30'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '49',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000361',
    '2026-05-15 18:29:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '32',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000362',
    '2024-11-22 13:09:01'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '82',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000363',
    '2025-11-18 11:56:50'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '195',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000364',
    '2026-02-19 12:06:16'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '72',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000365',
    '2025-10-01 12:03:57'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '10',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000366',
    '2025-12-25 01:48:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '32',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000367',
    '2025-06-07 09:39:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '35',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000368',
    '2025-07-06 10:30:48'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '62',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000369',
    '2026-09-05 02:40:42'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '10',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000370',
    '2026-05-05 23:09:23'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '779',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000371',
    '2025-12-19 23:47:55'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '77',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000372',
    '2025-12-28 17:51:51'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '82',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000373',
    '2026-01-27 16:47:00'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '72',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000374',
    '2025-10-16 02:32:12'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '141',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000375',
    '2026-10-25 23:01:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '53',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000376',
    '2025-01-01 21:38:51'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CARD_BLOCKED',
    'CARD',
    '97',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000377',
    '2026-09-07 23:28:35'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '89',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000378',
    '2025-09-19 20:01:59'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '2',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000379',
    '2026-08-03 06:47:19'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'USER_LOGOUT',
    'USER',
    '10',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000380',
    '2025-01-30 16:16:46'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '2',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000381',
    '2026-08-14 06:24:22'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '89',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000382',
    '2025-04-12 07:46:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '20',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000383',
    '2025-12-04 14:55:56'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '94',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000384',
    '2026-06-30 03:08:39'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '62',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000385',
    '2025-11-30 22:29:24'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '138',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000386',
    '2026-01-19 14:11:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000387',
    '2024-12-29 09:50:33'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '85',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000388',
    '2025-04-28 00:18:10'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '111',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000389',
    '2025-10-13 14:45:49'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '55',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000390',
    '2025-10-20 15:39:52'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '14',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000391',
    '2025-05-22 09:01:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '86',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000392',
    '2025-07-08 20:36:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '151',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000393',
    '2026-07-29 03:09:32'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '10',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000394',
    '2026-08-28 10:56:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '96',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000395',
    '2024-12-12 10:40:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '50',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000396',
    '2025-09-15 09:03:48'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '22',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000397',
    '2026-01-31 10:43:07'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '6',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000398',
    '2026-11-12 22:10:57'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '84',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000399',
    '2025-07-04 00:55:49'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'REPORT_GENERATED',
    'REPORT',
    '22',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000400',
    '2026-08-29 19:14:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '276',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000401',
    '2026-01-31 09:42:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '66',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000402',
    '2025-04-15 11:40:06'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '97',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "LOW"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000403',
    '2025-08-27 19:56:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '5',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000404',
    '2025-08-19 06:15:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '108',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000405',
    '2025-03-30 03:03:38'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '3',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000406',
    '2026-04-25 08:17:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '77',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.20',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000407',
    '2025-05-20 09:41:46'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '87',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000408',
    '2026-08-17 10:53:24'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '3',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000409',
    '2024-12-04 10:59:43'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '126',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000410',
    '2026-06-29 18:48:11'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'CARD_ACTIVATED',
    'CARD',
    '20',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000411',
    '2025-02-12 12:26:13'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'CARD_ACTIVATED',
    'CARD',
    '125',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000412',
    '2025-12-21 18:38:17'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '6',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000413',
    '2026-09-18 20:22:07'
);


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
    NULL,
    'AI_AGENT',
    'Risk Analysis Agent',
    'REPORT_GENERATED',
    'REPORT',
    '35',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.20',
    'BankMind API Client/1.0',
    'BM-REQ-000414',
    '2025-12-27 05:30:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'REPORT_GENERATED',
    'REPORT',
    '44',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000415',
    '2024-12-24 14:03:50'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'USER_LOGIN',
    'USER',
    '2',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000416',
    '2026-06-13 23:45:35'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '353',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000417',
    '2026-07-09 16:09:39'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '84',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000418',
    '2025-11-18 06:42:36'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'USER_LOGOUT',
    'USER',
    '7',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000419',
    '2025-02-20 04:42:12'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '1',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000420',
    '2026-04-17 22:27:59'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'CARD_ACTIVATED',
    'CARD',
    '3',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000421',
    '2026-11-14 03:19:03'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '123',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000422',
    '2026-09-11 07:29:27'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '41',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000423',
    '2025-11-11 04:55:52'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '3',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000424',
    '2026-09-12 20:30:41'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'CARD_ACTIVATED',
    'CARD',
    '90',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000425',
    '2026-04-17 16:57:32'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'CARD_ACTIVATED',
    'CARD',
    '56',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000426',
    '2026-08-26 12:10:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '110',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000427',
    '2026-01-04 10:44:08'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '77',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000428',
    '2025-03-10 05:27:10'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '266',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000429',
    '2025-03-10 21:16:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '254',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000430',
    '2025-10-23 11:43:18'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '2',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000431',
    '2025-11-18 04:18:15'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'CARD_BLOCKED',
    'CARD',
    '94',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000432',
    '2025-05-12 09:32:10'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'USER_LOGIN',
    'USER',
    '10',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000433',
    '2026-09-14 15:19:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '130',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000434',
    '2026-02-01 16:56:27'
);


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
    NULL,
    'SYSTEM',
    'Transaction Processor',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '22',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'BankMind API Client/1.0',
    'BM-REQ-000435',
    '2025-02-04 20:17:27'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '11',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000436',
    '2025-06-17 08:25:42'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '82',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000437',
    '2025-01-25 16:24:36'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'USER_LOGOUT',
    'USER',
    '4',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000438',
    '2026-08-26 00:00:27'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '86',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000439',
    '2025-01-18 09:25:53'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '128',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000440',
    '2025-12-01 20:47:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '94',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000441',
    '2026-07-25 14:45:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '92',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000442',
    '2025-04-10 16:58:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGOUT',
    'USER',
    '8',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000443',
    '2025-04-21 09:45:02'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '87',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000444',
    '2026-07-27 07:30:38'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '24',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000445',
    '2025-07-27 02:34:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '92',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "HIGH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000446',
    '2025-01-20 00:33:28'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '10',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000447',
    '2025-04-16 02:15:11'
);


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
    NULL,
    'SYSTEM',
    'BankMind Scheduler',
    'ACCOUNT_STATUS_UPDATED',
    'ACCOUNT',
    '58',
    'Bank account status was changed.',
    '{"account_status": "ACTIVE"}',
    '{"account_status": "DORMANT"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000448',
    '2025-06-12 14:09:16'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '42',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000449',
    '2026-08-25 19:41:21'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '39',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000450',
    '2025-02-23 06:59:40'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '376',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000451',
    '2025-05-12 06:54:06'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '278',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000452',
    '2025-12-02 16:40:21'
);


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
    NULL,
    'AI_AGENT',
    'BankMind AI Assistant',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '189',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000453',
    '2026-01-12 12:02:31'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'REPORT_GENERATED',
    'REPORT',
    '8',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000454',
    '2026-06-30 05:38:18'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'CARD_BLOCKED',
    'CARD',
    '96',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000455',
    '2025-08-10 12:44:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '76',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000456',
    '2025-04-20 13:33:32'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '805',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'BankMind AI Internal Service',
    'BM-REQ-000457',
    '2024-12-05 03:56:53'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '70',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000458',
    '2025-04-03 11:51:32'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '833',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000459',
    '2026-07-21 20:18:51'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 8
)
,
    'USER',
    'Pooja Joshi',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '16',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '127.0.0.1',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000460',
    '2026-08-22 10:05:17'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'USER_LOGOUT',
    'USER',
    '4',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000461',
    '2025-12-22 10:25:34'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'AI_INSIGHT_GENERATED',
    'AI_INSIGHT',
    '7',
    'An AI-generated banking insight was created.',
    NULL,
    '{"insight_status": "GENERATED", "generated_by": "BankMind AI"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000462',
    '2024-12-29 04:56:46'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'CARD_ACTIVATED',
    'CARD',
    '143',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000463',
    '2025-05-08 06:43:47'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '2',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000464',
    '2026-09-20 07:44:00'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '2',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000465',
    '2025-04-04 18:29:12'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_PROCESSED',
    'TRANSACTION',
    '463',
    'A banking transaction was processed.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000466',
    '2025-01-29 23:40:54'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'CUSTOMER_UPDATED',
    'CUSTOMER',
    '6',
    'Customer information was updated.',
    '{"address": "Old customer address"}',
    '{"address": "Updated customer address"}',
    '192.168.1.15',
    'BankMind API Client/1.0',
    'BM-REQ-000467',
    '2025-08-07 13:58:58'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 7
)
,
    'USER',
    'Arjun Mehta',
    'REPORT_GENERATED',
    'REPORT',
    '4',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '192.168.1.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000468',
    '2025-10-27 00:17:32'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '36',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.10',
    'BankMind API Client/1.0',
    'BM-REQ-000469',
    '2025-08-23 10:24:54'
);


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
    NULL,
    'SYSTEM',
    'Notification Service',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '5',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '10.0.0.25',
    'BankMind AI Internal Service',
    'BM-REQ-000470',
    '2025-06-30 00:49:35'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '36',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '172.16.0.10',
    'BankMind API Client/1.0',
    'BM-REQ-000471',
    '2025-09-19 08:33:52'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'USER_LOGIN',
    'USER',
    '7',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000472',
    '2024-11-22 02:45:06'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'FRAUD_ALERT_GENERATED',
    'SECURITY_ALERT',
    '65',
    'A potential suspicious activity alert was generated.',
    NULL,
    '{"alert_status": "OPEN", "risk_level": "HIGH"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000473',
    '2025-12-28 01:41:10'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '16',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000474',
    '2026-02-08 13:41:36'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '499',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000475',
    '2026-06-12 12:10:51'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '295',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000476',
    '2025-10-21 02:54:31'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '735',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000477',
    '2025-03-27 14:47:58'
);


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
    NULL,
    'AI_AGENT',
    'Fraud Detection Agent',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '145',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.25',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000478',
    '2026-05-13 21:54:18'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'CUSTOMER_CREATED',
    'CUSTOMER',
    '8',
    'A new customer record was created.',
    NULL,
    '{"customer_status": "ACTIVE", "record_source": "BANK_BRANCH"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000479',
    '2026-03-28 17:55:14'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 1
)
,
    'USER',
    'Rajesh Kumar',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '413',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000480',
    '2026-07-12 03:25:12'
);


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
    NULL,
    'AI_AGENT',
    'Financial Insights Agent',
    'USER_LOGOUT',
    'USER',
    '1',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000481',
    '2026-06-23 18:28:07'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'BENEFICIARY_ADDED',
    'BENEFICIARY',
    '19',
    'A new payment beneficiary was added.',
    NULL,
    '{"beneficiary_status": "ACTIVE"}',
    '10.0.0.25',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000482',
    '2025-11-05 01:25:24'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '41',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000483',
    '2025-08-31 16:33:06'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '6',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '127.0.0.1',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000484',
    '2026-04-07 18:23:01'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 5
)
,
    'USER',
    'Rahul Gupta',
    'ACCOUNT_CREATED',
    'ACCOUNT',
    '46',
    'A new bank account was created.',
    NULL,
    '{"account_status": "ACTIVE", "currency_code": "INR"}',
    '10.0.0.15',
    'BankMind API Client/1.0',
    'BM-REQ-000485',
    '2026-11-20 18:58:13'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 10
)
,
    'USER',
    'Anjali Rao',
    'EMI_PAYMENT_RECORDED',
    'LOAN_REPAYMENT',
    '453',
    'A loan installment payment was recorded.',
    '{"payment_status": "PENDING", "paid_amount": 0}',
    '{"payment_status": "PAID", "paid_amount": 15000}',
    '192.168.1.10',
    'BankMind AI Internal Service',
    'BM-REQ-000486',
    '2025-02-05 19:14:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'TRANSACTION_FAILED',
    'TRANSACTION',
    '178',
    'A banking transaction failed during processing.',
    '{"transaction_status": "PENDING"}',
    '{"transaction_status": "FAILED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000487',
    '2025-12-30 09:42:50'
);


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
    NULL,
    'SYSTEM',
    'Banking System',
    'CARD_ACTIVATED',
    'CARD',
    '3',
    'A bank card was activated.',
    '{"card_status": "INACTIVE"}',
    '{"card_status": "ACTIVE"}',
    '192.168.1.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000488',
    '2026-02-24 08:11:32'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'USER_LOGIN',
    'USER',
    '1',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '172.16.0.10',
    'BankMind AI Internal Service',
    'BM-REQ-000489',
    '2025-10-22 23:52:17'
);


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
    NULL,
    'AI_AGENT',
    'Loan Analysis Agent',
    'REPORT_GENERATED',
    'REPORT',
    '49',
    'A banking report was generated.',
    NULL,
    '{"report_status": "GENERATED", "format": "PDF"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000490',
    '2025-11-27 19:56:47'
);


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
    NULL,
    'SYSTEM',
    'Loan Processing Service',
    'DATA_VALIDATION_COMPLETED',
    'SYSTEM',
    '4',
    'Banking data validation was completed.',
    '{"validation_status": "IN_PROGRESS"}',
    '{"validation_status": "COMPLETED", "invalid_records": 0}',
    '192.168.1.10',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000491',
    '2026-06-08 23:23:44'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'LOAN_APPLICATION_CREATED',
    'LOAN',
    '14',
    'A new loan application was submitted.',
    NULL,
    '{"loan_status": "PENDING"}',
    '192.168.1.15',
    'BankMind AI Internal Service',
    'BM-REQ-000492',
    '2026-09-08 03:22:54'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'RISK_ANALYSIS_COMPLETED',
    'RISK_ANALYSIS',
    '12',
    'AI risk analysis was completed.',
    '{"analysis_status": "IN_PROGRESS"}',
    '{"analysis_status": "COMPLETED", "risk_level": "MEDIUM"}',
    '10.0.0.15',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000493',
    '2025-03-23 17:29:04'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 3
)
,
    'USER',
    'Amit Verma',
    'SYSTEM_BACKUP_COMPLETED',
    'SYSTEM',
    '7',
    'Scheduled system backup completed successfully.',
    '{"backup_status": "IN_PROGRESS"}',
    '{"backup_status": "COMPLETED"}',
    '192.168.1.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000494',
    '2026-06-15 13:52:36'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 4
)
,
    'USER',
    'Neha Singh',
    'CARD_BLOCKED',
    'CARD',
    '142',
    'A bank card was blocked.',
    '{"card_status": "ACTIVE"}',
    '{"card_status": "BLOCKED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000495',
    '2025-05-18 06:10:07'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'USER_LOGOUT',
    'USER',
    '7',
    'User logged out of the banking platform.',
    '{"login_status": "LOGGED_IN"}',
    '{"login_status": "LOGGED_OUT"}',
    '127.0.0.1',
    'BankMind AI Internal Service',
    'BM-REQ-000496',
    '2025-04-15 19:48:50'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 6
)
,
    'USER',
    'Sneha Patel',
    'USER_LOGIN',
    'USER',
    '7',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '127.0.0.1',
    'BankMind API Client/1.0',
    'BM-REQ-000497',
    '2026-08-25 05:06:08'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'USER_LOGIN',
    'USER',
    '4',
    'User successfully logged into the banking platform.',
    '{"login_status": "LOGGED_OUT"}',
    '{"login_status": "LOGGED_IN"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Chrome/130.0',
    'BM-REQ-000498',
    '2026-05-31 16:35:27'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 2
)
,
    'USER',
    'Priya Sharma',
    'LOAN_STATUS_UPDATED',
    'LOAN',
    '51',
    'Loan application status was updated.',
    '{"loan_status": "UNDER_REVIEW"}',
    '{"loan_status": "APPROVED"}',
    '172.16.0.10',
    'Mozilla/5.0 (Macintosh; Intel Mac OS X) Safari/605.1.15',
    'BM-REQ-000499',
    '2025-07-27 22:01:09'
);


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
    
(
    SELECT user_id
    FROM users
    WHERE user_id = 9
)
,
    'USER',
    'Vikram Shah',
    'BENEFICIARY_UPDATED',
    'BENEFICIARY',
    '48',
    'Beneficiary information was updated.',
    '{"beneficiary_status": "INACTIVE"}',
    '{"beneficiary_status": "ACTIVE"}',
    '192.168.1.20',
    'Mozilla/5.0 (Windows NT 10.0; Win64; x64) Firefox/130.0',
    'BM-REQ-000500',
    '2025-11-08 01:56:19'
);


COMMIT;

-- End of audit log seed data