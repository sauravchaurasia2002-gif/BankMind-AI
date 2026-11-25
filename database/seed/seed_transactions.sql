-- BankMind AI Transaction Seed Data
-- 500 Synthetic Transactions

USE bankmind_ai;

START TRANSACTION;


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    'BM20261122000001',
    'LOAN_DISBURSEMENT',
    64552.22,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Business loan disbursement',
    '2026-04-08 03:39:35'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    'BM20261122000002',
    'LOAN_DISBURSEMENT',
    447167.99,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2026-10-21 07:39:19'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 107
)
,
    NULL,
    'BM20261122000003',
    'WITHDRAWAL',
    25317.23,
    'INR',
    'PENDING',
    'MOBILE',
    'Cash withdrawal',
    '2025-01-25 12:53:58'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
,
    'BM20261122000004',
    'INTEREST',
    2950.44,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Quarterly interest payment',
    '2026-06-11 17:21:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    NULL,
    'BM20261122000005',
    'WITHDRAWAL',
    10844.16,
    'INR',
    'COMPLETED',
    'ATM',
    'ATM cash withdrawal',
    '2026-08-19 18:54:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'BM20261122000006',
    'LOAN_REPAYMENT',
    17525.81,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Loan repayment received',
    '2025-08-08 13:13:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    'BM20261122000007',
    'DEPOSIT',
    110632.11,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash deposited at bank branch',
    '2025-04-10 01:44:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    'BM20261122000008',
    'LOAN_DISBURSEMENT',
    121670.16,
    'INR',
    'COMPLETED',
    'ATM',
    'Home loan amount disbursed',
    '2026-03-29 05:03:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    'BM20261122000009',
    'INTEREST',
    3182.07,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly interest credit',
    '2025-11-24 01:06:44'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 41
)
,
    'BM20261122000010',
    'LOAN_DISBURSEMENT',
    327537.34,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Home loan amount disbursed',
    '2025-05-24 23:49:37'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    'BM20261122000011',
    'INTEREST',
    1357.04,
    'INR',
    'FAILED',
    'SYSTEM',
    'Savings account interest credited',
    '2026-04-11 20:56:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 145
)
,
    NULL,
    'BM20261122000012',
    'LOAN_REPAYMENT',
    2088.96,
    'INR',
    'COMPLETED',
    'UPI',
    'EMI payment',
    '2026-09-16 01:03:31'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'BM20261122000013',
    'TRANSFER',
    64181.65,
    'INR',
    'COMPLETED',
    'IMPS',
    'Mobile banking transfer',
    '2026-06-28 23:05:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    'BM20261122000014',
    'LOAN_DISBURSEMENT',
    296447.14,
    'INR',
    'COMPLETED',
    'RTGS',
    'Business loan disbursement',
    '2025-11-17 00:45:18'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
,
    'BM20261122000015',
    'INTEREST',
    463.64,
    'INR',
    'PENDING',
    'ATM',
    'Monthly interest credit',
    '2026-06-18 09:53:44'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000016',
    'INTEREST',
    2986.08,
    'INR',
    'COMPLETED',
    'IMPS',
    'Savings account interest credited',
    '2025-05-29 23:35:11'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
,
    'BM20261122000017',
    'LOAN_DISBURSEMENT',
    363153.69,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2026-02-21 09:24:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 129
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    'BM20261122000018',
    'TRANSFER',
    130712.19,
    'INR',
    'COMPLETED',
    'UPI',
    'Mobile banking transfer',
    '2025-06-28 02:14:08'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 138
)
,
    NULL,
    'BM20261122000019',
    'LOAN_REPAYMENT',
    32128.00,
    'INR',
    'COMPLETED',
    'ONLINE',
    'EMI payment',
    '2025-11-05 02:51:30'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    'BM20261122000020',
    'DEPOSIT',
    119989.44,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash deposited at bank branch',
    '2025-11-15 21:32:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    NULL,
    'BM20261122000021',
    'WITHDRAWAL',
    43912.68,
    'INR',
    'FAILED',
    'ATM',
    'Cash withdrawal',
    '2025-07-13 06:13:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 108
)
,
    NULL,
    'BM20261122000022',
    'WITHDRAWAL',
    33021.57,
    'INR',
    'FAILED',
    'ONLINE',
    'Cash withdrawal',
    '2026-02-23 13:31:41'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    'BM20261122000023',
    'FEE',
    757.71,
    'INR',
    'COMPLETED',
    'UPI',
    'Bank service charges',
    '2025-10-09 09:04:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    NULL,
    'BM20261122000024',
    'FEE',
    456.97,
    'INR',
    'COMPLETED',
    'ATM',
    'Account maintenance charges',
    '2025-12-11 07:58:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    'BM20261122000025',
    'FEE',
    228.02,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Bank service charges',
    '2026-04-02 06:17:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    'BM20261122000026',
    'DEPOSIT',
    103074.15,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account funding',
    '2026-04-16 13:06:26'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 110
)
,
    NULL,
    'BM20261122000027',
    'WITHDRAWAL',
    39252.51,
    'INR',
    'COMPLETED',
    'MOBILE',
    'ATM cash withdrawal',
    '2026-08-18 05:12:40'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000028',
    'INTEREST',
    2061.40,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Savings account interest credited',
    '2025-01-01 08:56:55'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
,
    'BM20261122000029',
    'INTEREST',
    3643.79,
    'INR',
    'COMPLETED',
    'ATM',
    'Monthly interest credit',
    '2026-03-13 01:45:52'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 113
)
,
    'BM20261122000030',
    'INTEREST',
    709.51,
    'INR',
    'COMPLETED',
    'IMPS',
    'Monthly interest credit',
    '2026-03-12 05:59:44'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    'BM20261122000031',
    'DEPOSIT',
    10592.37,
    'INR',
    'REVERSED',
    'BRANCH',
    'Account funding',
    '2026-08-19 00:08:02'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 0
)
,
    'BM20261122000032',
    'INTEREST',
    2411.98,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Quarterly interest payment',
    '2026-06-06 18:56:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 124
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    'BM20261122000033',
    'TRANSFER',
    277992.16,
    'INR',
    'COMPLETED',
    'UPI',
    'Online fund transfer',
    '2025-09-14 12:30:19'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
,
    'BM20261122000034',
    'TRANSFER',
    65701.42,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'UPI fund transfer',
    '2026-09-20 21:19:20'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'BM20261122000035',
    'FEE',
    920.19,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Account maintenance charges',
    '2025-06-20 05:49:24'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    NULL,
    'BM20261122000036',
    'FEE',
    77.28,
    'INR',
    'COMPLETED',
    'RTGS',
    'Transaction processing fee',
    '2026-07-22 11:59:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
,
    NULL,
    'BM20261122000037',
    'FEE',
    49.34,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Transaction processing fee',
    '2026-01-02 23:14:45'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
,
    'BM20261122000038',
    'LOAN_DISBURSEMENT',
    163950.09,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Home loan amount disbursed',
    '2025-01-03 09:14:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 144
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000039',
    'TRANSFER',
    278740.99,
    'INR',
    'FAILED',
    'BRANCH',
    'Account to account transfer',
    '2025-08-09 10:07:28'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'BM20261122000040',
    'FEE',
    221.02,
    'INR',
    'COMPLETED',
    'NEFT',
    'Bank service charges',
    '2026-09-12 23:50:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    NULL,
    'BM20261122000041',
    'WITHDRAWAL',
    21965.41,
    'INR',
    'COMPLETED',
    'UPI',
    'Cash withdrawal',
    '2025-03-05 08:55:47'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
,
    'BM20261122000042',
    'LOAN_DISBURSEMENT',
    410381.03,
    'INR',
    'COMPLETED',
    'ATM',
    'Personal loan amount disbursed',
    '2026-07-07 23:06:40'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
,
    'BM20261122000043',
    'LOAN_DISBURSEMENT',
    281079.58,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Business loan disbursement',
    '2025-12-06 01:19:39'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 108
)
,
    'BM20261122000044',
    'INTEREST',
    1263.10,
    'INR',
    'FAILED',
    'BRANCH',
    'Quarterly interest payment',
    '2026-08-19 09:38:48'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000045',
    'DEPOSIT',
    1207.36,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2026-06-09 16:39:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'BM20261122000046',
    'FEE',
    19.57,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Transaction processing fee',
    '2025-05-13 07:25:42'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    'BM20261122000047',
    'FEE',
    156.61,
    'INR',
    'COMPLETED',
    'UPI',
    'Account maintenance charges',
    '2025-11-14 07:17:15'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    'BM20261122000048',
    'LOAN_DISBURSEMENT',
    132269.57,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2025-10-01 10:08:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    'BM20261122000049',
    'LOAN_REPAYMENT',
    8543.84,
    'INR',
    'COMPLETED',
    'ONLINE',
    'EMI payment',
    '2025-09-26 07:50:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    'BM20261122000050',
    'TRANSFER',
    234824.76,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account to account transfer',
    '2026-02-22 02:56:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 58
)
,
    NULL,
    'BM20261122000051',
    'LOAN_REPAYMENT',
    23799.16,
    'INR',
    'COMPLETED',
    'IMPS',
    'Monthly loan installment',
    '2025-11-28 21:37:43'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'BM20261122000052',
    'DEPOSIT',
    132176.62,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2026-09-11 22:34:39'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    'BM20261122000053',
    'LOAN_DISBURSEMENT',
    490763.35,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Business loan disbursement',
    '2026-07-26 23:13:47'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
,
    'BM20261122000054',
    'TRANSFER',
    11958.03,
    'INR',
    'COMPLETED',
    'NEFT',
    'UPI fund transfer',
    '2026-01-04 16:51:05'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 137
)
,
    NULL,
    'BM20261122000055',
    'FEE',
    198.18,
    'INR',
    'PENDING',
    'RTGS',
    'Transaction processing fee',
    '2026-11-20 13:48:38'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    'BM20261122000056',
    'LOAN_DISBURSEMENT',
    470728.93,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Business loan disbursement',
    '2025-11-14 17:02:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 79
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 104
)
,
    'BM20261122000057',
    'TRANSFER',
    187135.05,
    'INR',
    'COMPLETED',
    'ATM',
    'Mobile banking transfer',
    '2026-01-18 14:16:35'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    'BM20261122000058',
    'INTEREST',
    3489.07,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Monthly interest credit',
    '2025-09-17 18:56:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    'BM20261122000059',
    'FEE',
    307.94,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Bank service charges',
    '2026-01-14 22:17:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 54
)
,
    NULL,
    'BM20261122000060',
    'LOAN_REPAYMENT',
    29209.25,
    'INR',
    'COMPLETED',
    'IMPS',
    'EMI payment',
    '2025-08-26 16:38:30'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
,
    'BM20261122000061',
    'INTEREST',
    3970.74,
    'INR',
    'FAILED',
    'ONLINE',
    'Monthly interest credit',
    '2025-01-17 05:39:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'BM20261122000062',
    'LOAN_DISBURSEMENT',
    320141.02,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Personal loan amount disbursed',
    '2025-01-02 21:26:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    NULL,
    'BM20261122000063',
    'WITHDRAWAL',
    1318.83,
    'INR',
    'COMPLETED',
    'IMPS',
    'ATM cash withdrawal',
    '2025-03-07 06:05:19'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    'BM20261122000064',
    'LOAN_DISBURSEMENT',
    292078.74,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2025-07-03 18:11:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    'BM20261122000065',
    'LOAN_DISBURSEMENT',
    346934.98,
    'INR',
    'COMPLETED',
    'ATM',
    'Business loan disbursement',
    '2025-09-13 00:46:21'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 118
)
,
    NULL,
    'BM20261122000066',
    'FEE',
    469.90,
    'INR',
    'COMPLETED',
    'ATM',
    'Transaction processing fee',
    '2025-08-12 03:53:07'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    NULL,
    'BM20261122000067',
    'FEE',
    988.01,
    'INR',
    'COMPLETED',
    'IMPS',
    'Transaction processing fee',
    '2025-03-04 14:21:42'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'BM20261122000068',
    'INTEREST',
    4487.07,
    'INR',
    'COMPLETED',
    'IMPS',
    'Monthly interest credit',
    '2025-08-18 23:18:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    'BM20261122000069',
    'TRANSFER',
    229861.20,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Online fund transfer',
    '2026-02-13 16:43:30'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    'BM20261122000070',
    'TRANSFER',
    101086.34,
    'INR',
    'COMPLETED',
    'ATM',
    'Online fund transfer',
    '2026-07-04 03:14:55'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 106
)
,
    'BM20261122000071',
    'LOAN_DISBURSEMENT',
    114836.91,
    'INR',
    'COMPLETED',
    'NEFT',
    'Personal loan amount disbursed',
    '2025-05-15 15:46:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    NULL,
    'BM20261122000072',
    'WITHDRAWAL',
    41661.27,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Cash withdrawal',
    '2025-04-11 18:53:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 124
)
,
    'BM20261122000073',
    'TRANSFER',
    89934.49,
    'INR',
    'COMPLETED',
    'RTGS',
    'Online fund transfer',
    '2025-05-19 12:51:22'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 119
)
,
    'BM20261122000074',
    'TRANSFER',
    131032.87,
    'INR',
    'PENDING',
    'NEFT',
    'Online fund transfer',
    '2025-01-06 18:01:10'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    NULL,
    'BM20261122000075',
    'FEE',
    538.78,
    'INR',
    'FAILED',
    'BRANCH',
    'Account maintenance charges',
    '2026-08-28 09:20:18'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    NULL,
    'BM20261122000076',
    'LOAN_REPAYMENT',
    23354.07,
    'INR',
    'COMPLETED',
    'RTGS',
    'Loan repayment received',
    '2025-12-22 01:02:02'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 120
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    'BM20261122000077',
    'TRANSFER',
    228488.30,
    'INR',
    'COMPLETED',
    'RTGS',
    'Account to account transfer',
    '2026-03-09 05:45:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    'BM20261122000078',
    'TRANSFER',
    67654.54,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Online fund transfer',
    '2026-10-21 23:44:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'BM20261122000079',
    'WITHDRAWAL',
    6398.43,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Cash withdrawal',
    '2025-08-02 23:24:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    'BM20261122000080',
    'FEE',
    611.18,
    'INR',
    'COMPLETED',
    'ATM',
    'Transaction processing fee',
    '2026-06-07 21:24:56'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    'BM20261122000081',
    'DEPOSIT',
    185812.99,
    'INR',
    'COMPLETED',
    'RTGS',
    'Customer cash deposit',
    '2025-10-12 01:31:09'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
,
    'BM20261122000082',
    'DEPOSIT',
    139590.00,
    'INR',
    'COMPLETED',
    'ATM',
    'Account funding',
    '2025-04-22 07:14:41'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 125
)
,
    'BM20261122000083',
    'LOAN_DISBURSEMENT',
    191579.73,
    'INR',
    'COMPLETED',
    'NEFT',
    'Personal loan amount disbursed',
    '2026-11-09 17:26:47'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
,
    'BM20261122000084',
    'INTEREST',
    4804.33,
    'INR',
    'COMPLETED',
    'IMPS',
    'Savings account interest credited',
    '2024-11-28 03:10:12'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
,
    'BM20261122000085',
    'LOAN_DISBURSEMENT',
    265655.91,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Business loan disbursement',
    '2025-07-14 15:48:53'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    NULL,
    'BM20261122000086',
    'FEE',
    275.71,
    'INR',
    'COMPLETED',
    'ATM',
    'Bank service charges',
    '2026-02-09 16:19:37'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'BM20261122000087',
    'FEE',
    614.23,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Bank service charges',
    '2025-07-03 20:54:24'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 142
)
,
    NULL,
    'BM20261122000088',
    'WITHDRAWAL',
    17805.77,
    'INR',
    'COMPLETED',
    'UPI',
    'Cash withdrawal',
    '2025-03-21 22:40:53'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    NULL,
    'BM20261122000089',
    'FEE',
    948.58,
    'INR',
    'COMPLETED',
    'RTGS',
    'Transaction processing fee',
    '2025-07-09 12:31:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
,
    'BM20261122000090',
    'INTEREST',
    3233.06,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Quarterly interest payment',
    '2026-08-18 22:01:38'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    'BM20261122000091',
    'LOAN_DISBURSEMENT',
    129219.53,
    'INR',
    'COMPLETED',
    'NEFT',
    'Home loan amount disbursed',
    '2025-07-25 12:35:20'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    'BM20261122000092',
    'INTEREST',
    4983.19,
    'INR',
    'COMPLETED',
    'NEFT',
    'Quarterly interest payment',
    '2024-12-02 16:13:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    'BM20261122000093',
    'TRANSFER',
    69546.14,
    'INR',
    'COMPLETED',
    'NEFT',
    'Online fund transfer',
    '2026-07-22 13:13:48'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000094',
    'LOAN_DISBURSEMENT',
    247257.31,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2025-03-20 22:26:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'BM20261122000095',
    'TRANSFER',
    68631.21,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Account to account transfer',
    '2024-11-26 13:17:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    'BM20261122000096',
    'DEPOSIT',
    110895.11,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cash deposited at bank branch',
    '2025-02-06 14:52:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 64
)
,
    NULL,
    'BM20261122000097',
    'FEE',
    291.50,
    'INR',
    'COMPLETED',
    'NEFT',
    'Bank service charges',
    '2026-05-18 06:52:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    'BM20261122000098',
    'DEPOSIT',
    164512.07,
    'INR',
    'COMPLETED',
    'ATM',
    'Customer cash deposit',
    '2025-04-10 09:49:22'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 142
)
,
    NULL,
    'BM20261122000099',
    'WITHDRAWAL',
    40575.99,
    'INR',
    'FAILED',
    'ATM',
    'ATM cash withdrawal',
    '2026-03-13 04:25:39'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 113
)
,
    NULL,
    'BM20261122000100',
    'FEE',
    600.17,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Bank service charges',
    '2025-10-28 16:20:15'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    'BM20261122000101',
    'LOAN_REPAYMENT',
    29631.99,
    'INR',
    'COMPLETED',
    'BRANCH',
    'EMI payment',
    '2025-03-08 05:07:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'BM20261122000102',
    'WITHDRAWAL',
    13305.84,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Cash withdrawal',
    '2026-05-28 12:38:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    'BM20261122000103',
    'DEPOSIT',
    81999.26,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cheque deposit',
    '2026-01-28 07:33:06'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
,
    'BM20261122000104',
    'LOAN_DISBURSEMENT',
    148532.00,
    'INR',
    'COMPLETED',
    'ATM',
    'Business loan disbursement',
    '2024-12-19 00:14:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    NULL,
    'BM20261122000105',
    'FEE',
    664.57,
    'INR',
    'FAILED',
    'RTGS',
    'Transaction processing fee',
    '2026-07-27 12:54:48'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 78
)
,
    NULL,
    'BM20261122000106',
    'WITHDRAWAL',
    45429.73,
    'INR',
    'COMPLETED',
    'ATM',
    'Branch cash withdrawal',
    '2026-09-22 02:41:57'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    'BM20261122000107',
    'LOAN_DISBURSEMENT',
    413877.75,
    'INR',
    'FAILED',
    'IMPS',
    'Business loan disbursement',
    '2026-07-17 15:40:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    'BM20261122000108',
    'INTEREST',
    4713.95,
    'INR',
    'COMPLETED',
    'IMPS',
    'Quarterly interest payment',
    '2025-08-31 05:48:41'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    'BM20261122000109',
    'LOAN_DISBURSEMENT',
    167937.58,
    'INR',
    'COMPLETED',
    'ATM',
    'Business loan disbursement',
    '2026-04-01 11:47:52'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 113
)
,
    NULL,
    'BM20261122000110',
    'LOAN_REPAYMENT',
    13840.80,
    'INR',
    'PENDING',
    'ONLINE',
    'Loan repayment received',
    '2025-07-28 13:50:43'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    NULL,
    'BM20261122000111',
    'WITHDRAWAL',
    49847.58,
    'INR',
    'COMPLETED',
    'IMPS',
    'ATM cash withdrawal',
    '2026-08-20 15:37:39'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 126
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    'BM20261122000112',
    'TRANSFER',
    96656.95,
    'INR',
    'COMPLETED',
    'ONLINE',
    'UPI fund transfer',
    '2025-12-19 17:45:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
,
    NULL,
    'BM20261122000113',
    'LOAN_REPAYMENT',
    38144.74,
    'INR',
    'PENDING',
    'ATM',
    'Monthly loan installment',
    '2026-01-03 23:33:02'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 118
)
,
    NULL,
    'BM20261122000114',
    'LOAN_REPAYMENT',
    20506.67,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Loan repayment received',
    '2025-01-17 12:59:06'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    'BM20261122000115',
    'DEPOSIT',
    37922.72,
    'INR',
    'COMPLETED',
    'IMPS',
    'Customer cash deposit',
    '2025-02-19 16:38:45'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
,
    'BM20261122000116',
    'TRANSFER',
    164991.28,
    'INR',
    'FAILED',
    'IMPS',
    'Online fund transfer',
    '2024-12-06 15:05:32'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'BM20261122000117',
    'LOAN_DISBURSEMENT',
    87605.30,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2025-10-01 05:20:47'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
,
    'BM20261122000118',
    'INTEREST',
    4735.83,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Monthly interest credit',
    '2025-06-29 22:06:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
,
    'BM20261122000119',
    'TRANSFER',
    124939.36,
    'INR',
    'COMPLETED',
    'IMPS',
    'UPI fund transfer',
    '2026-03-17 16:06:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 106
)
,
    NULL,
    'BM20261122000120',
    'WITHDRAWAL',
    46101.22,
    'INR',
    'COMPLETED',
    'ONLINE',
    'ATM cash withdrawal',
    '2026-09-11 22:40:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 148
)
,
    NULL,
    'BM20261122000121',
    'LOAN_REPAYMENT',
    25633.01,
    'INR',
    'COMPLETED',
    'UPI',
    'EMI payment',
    '2026-01-20 11:22:13'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000122',
    'INTEREST',
    4327.65,
    'INR',
    'COMPLETED',
    'IMPS',
    'Monthly interest credit',
    '2025-12-03 20:38:11'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    'BM20261122000123',
    'INTEREST',
    2282.17,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Quarterly interest payment',
    '2024-12-08 00:02:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    NULL,
    'BM20261122000124',
    'WITHDRAWAL',
    42815.05,
    'INR',
    'COMPLETED',
    'NEFT',
    'Branch cash withdrawal',
    '2025-07-25 18:51:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 128
)
,
    NULL,
    'BM20261122000125',
    'LOAN_REPAYMENT',
    41127.00,
    'INR',
    'REVERSED',
    'IMPS',
    'EMI payment',
    '2026-10-16 04:08:37'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 3
)
,
    'BM20261122000126',
    'TRANSFER',
    260975.24,
    'INR',
    'COMPLETED',
    'IMPS',
    'Online fund transfer',
    '2026-08-11 13:35:27'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 86
)
,
    'BM20261122000127',
    'INTEREST',
    4355.96,
    'INR',
    'FAILED',
    'ATM',
    'Monthly interest credit',
    '2025-07-29 23:05:27'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    'BM20261122000128',
    'LOAN_DISBURSEMENT',
    204766.83,
    'INR',
    'COMPLETED',
    'NEFT',
    'Home loan amount disbursed',
    '2024-12-31 13:18:42'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    'BM20261122000129',
    'LOAN_DISBURSEMENT',
    362171.54,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2026-10-16 10:15:33'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000130',
    'LOAN_DISBURSEMENT',
    345355.79,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Business loan disbursement',
    '2026-08-21 16:56:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
,
    'BM20261122000131',
    'LOAN_DISBURSEMENT',
    437563.82,
    'INR',
    'COMPLETED',
    'UPI',
    'Personal loan amount disbursed',
    '2026-10-24 07:03:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 144
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    'BM20261122000132',
    'TRANSFER',
    107859.77,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Online fund transfer',
    '2025-05-27 17:44:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    'BM20261122000133',
    'WITHDRAWAL',
    4040.52,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Cash withdrawal',
    '2025-06-30 11:30:29'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 139
)
,
    'BM20261122000134',
    'INTEREST',
    3193.14,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Savings account interest credited',
    '2025-08-02 22:16:04'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 64
)
,
    'BM20261122000135',
    'DEPOSIT',
    88625.09,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2025-02-05 17:17:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    NULL,
    'BM20261122000136',
    'LOAN_REPAYMENT',
    15455.02,
    'INR',
    'REVERSED',
    'IMPS',
    'EMI payment',
    '2026-08-05 00:06:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 101
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'BM20261122000137',
    'TRANSFER',
    172656.17,
    'INR',
    'REVERSED',
    'UPI',
    'Account to account transfer',
    '2026-10-30 08:46:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    'BM20261122000138',
    'FEE',
    866.42,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Account maintenance charges',
    '2025-03-11 14:39:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'BM20261122000139',
    'FEE',
    803.91,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Transaction processing fee',
    '2025-02-24 23:36:54'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 148
)
,
    'BM20261122000140',
    'DEPOSIT',
    180729.04,
    'INR',
    'COMPLETED',
    'UPI',
    'Cheque deposit',
    '2025-08-28 07:31:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    'BM20261122000141',
    'LOAN_DISBURSEMENT',
    74391.79,
    'INR',
    'FAILED',
    'NEFT',
    'Personal loan amount disbursed',
    '2025-09-23 02:20:43'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    NULL,
    'BM20261122000142',
    'LOAN_REPAYMENT',
    27200.68,
    'INR',
    'REVERSED',
    'SYSTEM',
    'Loan repayment received',
    '2025-06-26 22:49:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 119
)
,
    NULL,
    'BM20261122000143',
    'LOAN_REPAYMENT',
    47237.30,
    'INR',
    'FAILED',
    'UPI',
    'Monthly loan installment',
    '2025-12-11 04:32:49'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'BM20261122000144',
    'WITHDRAWAL',
    37732.16,
    'INR',
    'COMPLETED',
    'RTGS',
    'ATM cash withdrawal',
    '2025-04-30 19:25:22'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 149
)
,
    'BM20261122000145',
    'DEPOSIT',
    53259.49,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account funding',
    '2025-01-02 23:11:42'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
,
    NULL,
    'BM20261122000146',
    'LOAN_REPAYMENT',
    32108.19,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Loan repayment received',
    '2025-07-28 07:49:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 104
)
,
    NULL,
    'BM20261122000147',
    'FEE',
    229.15,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account maintenance charges',
    '2024-12-04 21:44:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 60
)
,
    NULL,
    'BM20261122000148',
    'WITHDRAWAL',
    2362.81,
    'INR',
    'PENDING',
    'IMPS',
    'Branch cash withdrawal',
    '2026-07-27 05:12:05'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    NULL,
    'BM20261122000149',
    'WITHDRAWAL',
    19493.43,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'ATM cash withdrawal',
    '2025-09-18 11:21:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    'BM20261122000150',
    'LOAN_DISBURSEMENT',
    58520.60,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2026-02-09 07:32:56'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 139
)
,
    'BM20261122000151',
    'INTEREST',
    2229.03,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly interest credit',
    '2026-08-12 19:21:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 54
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    'BM20261122000152',
    'TRANSFER',
    18634.75,
    'INR',
    'COMPLETED',
    'ATM',
    'Account to account transfer',
    '2025-08-14 05:24:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    'BM20261122000153',
    'LOAN_REPAYMENT',
    17008.70,
    'INR',
    'REVERSED',
    'MOBILE',
    'EMI payment',
    '2026-09-12 12:33:43'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    NULL,
    'BM20261122000154',
    'WITHDRAWAL',
    40671.34,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cash withdrawal',
    '2025-03-22 08:38:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    'BM20261122000155',
    'WITHDRAWAL',
    27056.75,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash withdrawal',
    '2025-01-15 07:48:05'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    'BM20261122000156',
    'TRANSFER',
    237100.41,
    'INR',
    'COMPLETED',
    'NEFT',
    'Online fund transfer',
    '2026-11-06 02:23:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    'BM20261122000157',
    'LOAN_DISBURSEMENT',
    216270.67,
    'INR',
    'COMPLETED',
    'ATM',
    'Business loan disbursement',
    '2025-07-22 16:25:08'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    'BM20261122000158',
    'FEE',
    117.96,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Bank service charges',
    '2025-01-16 13:45:17'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    'BM20261122000159',
    'LOAN_DISBURSEMENT',
    482372.83,
    'INR',
    'COMPLETED',
    'IMPS',
    'Home loan amount disbursed',
    '2025-10-06 17:13:12'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
,
    'BM20261122000160',
    'LOAN_DISBURSEMENT',
    455753.41,
    'INR',
    'COMPLETED',
    'ATM',
    'Personal loan amount disbursed',
    '2025-12-27 10:35:34'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    NULL,
    'BM20261122000161',
    'WITHDRAWAL',
    13823.30,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Branch cash withdrawal',
    '2024-11-22 20:54:02'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    NULL,
    'BM20261122000162',
    'FEE',
    301.95,
    'INR',
    'COMPLETED',
    'RTGS',
    'Transaction processing fee',
    '2026-08-13 04:34:28'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    NULL,
    'BM20261122000163',
    'LOAN_REPAYMENT',
    11143.64,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Loan repayment received',
    '2025-09-24 20:24:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'BM20261122000164',
    'INTEREST',
    3650.77,
    'INR',
    'COMPLETED',
    'NEFT',
    'Savings account interest credited',
    '2025-01-09 23:27:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    'BM20261122000165',
    'LOAN_DISBURSEMENT',
    462262.67,
    'INR',
    'COMPLETED',
    'ATM',
    'Business loan disbursement',
    '2026-08-18 17:00:58'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
,
    'BM20261122000166',
    'LOAN_DISBURSEMENT',
    192596.96,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Home loan amount disbursed',
    '2025-03-31 12:17:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 79
)
,
    'BM20261122000167',
    'LOAN_DISBURSEMENT',
    69893.33,
    'INR',
    'COMPLETED',
    'RTGS',
    'Home loan amount disbursed',
    '2026-09-30 22:16:04'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'BM20261122000168',
    'DEPOSIT',
    115794.74,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cheque deposit',
    '2026-04-07 04:48:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 142
)
,
    'BM20261122000169',
    'DEPOSIT',
    152639.82,
    'INR',
    'COMPLETED',
    'RTGS',
    'Cash deposited at bank branch',
    '2025-04-26 10:06:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'BM20261122000170',
    'FEE',
    929.79,
    'INR',
    'COMPLETED',
    'UPI',
    'Transaction processing fee',
    '2026-10-24 02:10:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 144
)
,
    NULL,
    'BM20261122000171',
    'LOAN_REPAYMENT',
    15794.74,
    'INR',
    'COMPLETED',
    'BRANCH',
    'EMI payment',
    '2026-05-21 03:31:28'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 55
)
,
    'BM20261122000172',
    'INTEREST',
    357.23,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Quarterly interest payment',
    '2026-08-20 13:25:33'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
,
    'BM20261122000173',
    'INTEREST',
    2273.69,
    'INR',
    'COMPLETED',
    'UPI',
    'Savings account interest credited',
    '2025-12-24 12:04:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 108
)
,
    NULL,
    'BM20261122000174',
    'WITHDRAWAL',
    7954.75,
    'INR',
    'COMPLETED',
    'ATM',
    'ATM cash withdrawal',
    '2026-02-16 16:36:25'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 110
)
,
    NULL,
    'BM20261122000175',
    'FEE',
    447.62,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Account maintenance charges',
    '2026-07-28 20:10:22'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 11
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
,
    'BM20261122000176',
    'TRANSFER',
    203626.26,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'UPI fund transfer',
    '2025-01-07 21:30:39'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
,
    NULL,
    'BM20261122000177',
    'FEE',
    64.23,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Bank service charges',
    '2026-07-04 23:26:13'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    'BM20261122000178',
    'DEPOSIT',
    2042.12,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Customer cash deposit',
    '2026-07-12 18:53:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    'BM20261122000179',
    'FEE',
    563.14,
    'INR',
    'COMPLETED',
    'NEFT',
    'Bank service charges',
    '2026-09-09 18:17:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    'BM20261122000180',
    'DEPOSIT',
    92220.97,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account funding',
    '2025-04-11 17:06:37'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    'BM20261122000181',
    'LOAN_DISBURSEMENT',
    323669.42,
    'INR',
    'COMPLETED',
    'RTGS',
    'Business loan disbursement',
    '2026-10-31 20:54:56'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    'BM20261122000182',
    'INTEREST',
    4161.81,
    'INR',
    'FAILED',
    'ATM',
    'Quarterly interest payment',
    '2025-09-01 04:53:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    NULL,
    'BM20261122000183',
    'FEE',
    406.45,
    'INR',
    'COMPLETED',
    'UPI',
    'Account maintenance charges',
    '2025-12-10 00:40:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'BM20261122000184',
    'DEPOSIT',
    102341.42,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Customer cash deposit',
    '2026-05-07 20:01:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'BM20261122000185',
    'WITHDRAWAL',
    5229.95,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cash withdrawal',
    '2025-03-16 03:10:28'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
,
    NULL,
    'BM20261122000186',
    'LOAN_REPAYMENT',
    31583.46,
    'INR',
    'COMPLETED',
    'IMPS',
    'EMI payment',
    '2024-12-24 12:11:15'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    'BM20261122000187',
    'TRANSFER',
    45711.74,
    'INR',
    'COMPLETED',
    'IMPS',
    'Mobile banking transfer',
    '2025-02-13 21:42:53'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    'BM20261122000188',
    'FEE',
    83.45,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Account maintenance charges',
    '2026-09-24 19:18:53'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 148
)
,
    'BM20261122000189',
    'LOAN_DISBURSEMENT',
    433482.52,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Business loan disbursement',
    '2025-10-24 15:53:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 121
)
,
    NULL,
    'BM20261122000190',
    'LOAN_REPAYMENT',
    37076.59,
    'INR',
    'PENDING',
    'MOBILE',
    'EMI payment',
    '2025-12-27 10:42:45'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'BM20261122000191',
    'WITHDRAWAL',
    47890.35,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash withdrawal',
    '2026-08-27 14:22:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    'BM20261122000192',
    'WITHDRAWAL',
    35410.32,
    'INR',
    'REVERSED',
    'SYSTEM',
    'ATM cash withdrawal',
    '2025-06-04 10:32:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    'BM20261122000193',
    'TRANSFER',
    275422.07,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account to account transfer',
    '2024-12-26 10:58:18'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    'BM20261122000194',
    'TRANSFER',
    28804.53,
    'INR',
    'COMPLETED',
    'UPI',
    'Account to account transfer',
    '2026-03-08 08:50:07'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    'BM20261122000195',
    'FEE',
    666.98,
    'INR',
    'FAILED',
    'UPI',
    'Transaction processing fee',
    '2025-01-19 18:28:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    'BM20261122000196',
    'LOAN_DISBURSEMENT',
    469621.08,
    'INR',
    'COMPLETED',
    'RTGS',
    'Business loan disbursement',
    '2025-02-01 20:46:50'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 108
)
,
    'BM20261122000197',
    'LOAN_DISBURSEMENT',
    416189.90,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Business loan disbursement',
    '2026-08-18 09:13:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'BM20261122000198',
    'TRANSFER',
    5960.05,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Online fund transfer',
    '2025-12-07 15:02:08'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    NULL,
    'BM20261122000199',
    'WITHDRAWAL',
    3950.54,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash withdrawal',
    '2025-06-20 13:05:16'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    'BM20261122000200',
    'LOAN_DISBURSEMENT',
    175014.54,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Personal loan amount disbursed',
    '2025-03-20 19:01:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 105
)
,
    NULL,
    'BM20261122000201',
    'WITHDRAWAL',
    41584.12,
    'INR',
    'COMPLETED',
    'ONLINE',
    'ATM cash withdrawal',
    '2025-08-31 07:08:58'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    'BM20261122000202',
    'LOAN_DISBURSEMENT',
    362596.98,
    'INR',
    'FAILED',
    'UPI',
    'Personal loan amount disbursed',
    '2025-08-20 00:13:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 118
)
,
    'BM20261122000203',
    'TRANSFER',
    289696.19,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Mobile banking transfer',
    '2025-11-10 11:58:18'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'BM20261122000204',
    'LOAN_REPAYMENT',
    19402.69,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Loan repayment received',
    '2026-05-01 10:43:30'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    'BM20261122000205',
    'DEPOSIT',
    128415.22,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Cheque deposit',
    '2026-08-08 13:57:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    'BM20261122000206',
    'DEPOSIT',
    152741.81,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Customer cash deposit',
    '2026-06-24 16:48:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 101
)
,
    NULL,
    'BM20261122000207',
    'LOAN_REPAYMENT',
    22830.84,
    'INR',
    'COMPLETED',
    'BRANCH',
    'EMI payment',
    '2025-09-24 06:48:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000208',
    'TRANSFER',
    71115.53,
    'INR',
    'REVERSED',
    'NEFT',
    'Mobile banking transfer',
    '2026-04-07 07:42:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 120
)
,
    NULL,
    'BM20261122000209',
    'LOAN_REPAYMENT',
    7729.44,
    'INR',
    'PENDING',
    'IMPS',
    'Loan repayment received',
    '2024-12-10 03:41:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 140
)
,
    NULL,
    'BM20261122000210',
    'FEE',
    15.20,
    'INR',
    'COMPLETED',
    'UPI',
    'Transaction processing fee',
    '2026-04-16 03:17:47'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'BM20261122000211',
    'FEE',
    532.49,
    'INR',
    'COMPLETED',
    'UPI',
    'Account maintenance charges',
    '2026-03-23 21:46:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 127
)
,
    NULL,
    'BM20261122000212',
    'WITHDRAWAL',
    21049.29,
    'INR',
    'COMPLETED',
    'IMPS',
    'Branch cash withdrawal',
    '2026-09-19 04:42:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    NULL,
    'BM20261122000213',
    'FEE',
    26.27,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account maintenance charges',
    '2026-06-27 22:08:07'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    NULL,
    'BM20261122000214',
    'FEE',
    359.29,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Bank service charges',
    '2025-01-11 05:37:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 99
)
,
    'BM20261122000215',
    'DEPOSIT',
    190704.03,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Account funding',
    '2025-05-04 07:59:59'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    'BM20261122000216',
    'DEPOSIT',
    127316.32,
    'INR',
    'REVERSED',
    'UPI',
    'Cheque deposit',
    '2026-11-05 19:44:19'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    NULL,
    'BM20261122000217',
    'WITHDRAWAL',
    36673.76,
    'INR',
    'COMPLETED',
    'NEFT',
    'Branch cash withdrawal',
    '2026-07-09 07:07:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000218',
    'TRANSFER',
    244145.91,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account to account transfer',
    '2024-12-09 15:19:02'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    'BM20261122000219',
    'LOAN_DISBURSEMENT',
    390333.30,
    'INR',
    'COMPLETED',
    'UPI',
    'Personal loan amount disbursed',
    '2026-04-30 07:08:43'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 9
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
,
    'BM20261122000220',
    'TRANSFER',
    280044.61,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Mobile banking transfer',
    '2025-07-25 23:31:02'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
,
    'BM20261122000221',
    'TRANSFER',
    258710.49,
    'INR',
    'PENDING',
    'NEFT',
    'UPI fund transfer',
    '2026-02-16 04:12:29'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 127
)
,
    'BM20261122000222',
    'LOAN_DISBURSEMENT',
    225470.95,
    'INR',
    'FAILED',
    'NEFT',
    'Home loan amount disbursed',
    '2026-05-14 14:40:26'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'BM20261122000223',
    'LOAN_REPAYMENT',
    26204.15,
    'INR',
    'COMPLETED',
    'RTGS',
    'EMI payment',
    '2026-09-02 17:03:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    'BM20261122000224',
    'TRANSFER',
    96702.82,
    'INR',
    'COMPLETED',
    'UPI',
    'UPI fund transfer',
    '2026-01-12 16:30:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    'BM20261122000225',
    'TRANSFER',
    134415.33,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account to account transfer',
    '2025-03-02 16:54:16'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
,
    'BM20261122000226',
    'LOAN_DISBURSEMENT',
    322381.14,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Personal loan amount disbursed',
    '2026-10-22 03:32:30'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 145
)
,
    NULL,
    'BM20261122000227',
    'WITHDRAWAL',
    3454.94,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash withdrawal',
    '2025-11-16 18:48:03'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'BM20261122000228',
    'FEE',
    161.90,
    'INR',
    'COMPLETED',
    'NEFT',
    'Transaction processing fee',
    '2025-11-06 16:34:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'BM20261122000229',
    'WITHDRAWAL',
    26520.05,
    'INR',
    'COMPLETED',
    'UPI',
    'Branch cash withdrawal',
    '2026-03-12 04:36:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    'BM20261122000230',
    'WITHDRAWAL',
    25002.29,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Branch cash withdrawal',
    '2026-07-24 23:12:33'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000231',
    'INTEREST',
    1080.71,
    'INR',
    'COMPLETED',
    'IMPS',
    'Savings account interest credited',
    '2026-05-02 04:16:30'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
,
    'BM20261122000232',
    'INTEREST',
    871.56,
    'INR',
    'COMPLETED',
    'ATM',
    'Monthly interest credit',
    '2024-12-23 21:06:15'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    'BM20261122000233',
    'DEPOSIT',
    110224.43,
    'INR',
    'COMPLETED',
    'UPI',
    'Cheque deposit',
    '2026-06-13 09:31:20'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'BM20261122000234',
    'FEE',
    232.00,
    'INR',
    'REVERSED',
    'ONLINE',
    'Bank service charges',
    '2026-03-24 14:45:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'BM20261122000235',
    'FEE',
    576.55,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Account maintenance charges',
    '2026-07-12 10:27:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 104
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 147
)
,
    'BM20261122000236',
    'TRANSFER',
    119748.91,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account to account transfer',
    '2025-06-01 17:47:01'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
,
    NULL,
    'BM20261122000237',
    'WITHDRAWAL',
    48621.75,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cash withdrawal',
    '2025-08-01 13:54:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 128
)
,
    NULL,
    'BM20261122000238',
    'LOAN_REPAYMENT',
    39123.01,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Monthly loan installment',
    '2026-07-12 16:59:20'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    NULL,
    'BM20261122000239',
    'LOAN_REPAYMENT',
    6645.98,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Loan repayment received',
    '2026-06-09 20:59:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    NULL,
    'BM20261122000240',
    'FEE',
    895.98,
    'INR',
    'COMPLETED',
    'UPI',
    'Bank service charges',
    '2026-05-04 09:37:06'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'BM20261122000241',
    'WITHDRAWAL',
    31288.62,
    'INR',
    'COMPLETED',
    'ATM',
    'Branch cash withdrawal',
    '2025-06-25 09:24:09'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
,
    NULL,
    'BM20261122000242',
    'FEE',
    162.65,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account maintenance charges',
    '2025-04-24 07:14:25'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    'BM20261122000243',
    'DEPOSIT',
    189735.10,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2025-01-25 01:03:53'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    'BM20261122000244',
    'FEE',
    642.60,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Bank service charges',
    '2026-01-29 09:22:08'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    NULL,
    'BM20261122000245',
    'WITHDRAWAL',
    40253.94,
    'INR',
    'COMPLETED',
    'UPI',
    'Cash withdrawal',
    '2025-08-15 06:05:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 80
)
,
    'BM20261122000246',
    'INTEREST',
    2083.95,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly interest credit',
    '2025-03-11 03:30:34'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 131
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
,
    'BM20261122000247',
    'TRANSFER',
    220392.83,
    'INR',
    'COMPLETED',
    'RTGS',
    'Account to account transfer',
    '2026-07-11 19:14:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
,
    'BM20261122000248',
    'TRANSFER',
    72900.49,
    'INR',
    'COMPLETED',
    'IMPS',
    'Mobile banking transfer',
    '2026-03-14 03:36:39'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 80
)
,
    'BM20261122000249',
    'INTEREST',
    4322.18,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Savings account interest credited',
    '2025-12-21 11:42:26'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 127
)
,
    NULL,
    'BM20261122000250',
    'LOAN_REPAYMENT',
    8387.45,
    'INR',
    'REVERSED',
    'IMPS',
    'Monthly loan installment',
    '2025-06-29 21:30:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    'BM20261122000251',
    'DEPOSIT',
    189073.94,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Cash deposited at bank branch',
    '2026-04-15 11:30:04'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 2
)
,
    'BM20261122000252',
    'DEPOSIT',
    56630.59,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cash deposited at bank branch',
    '2026-02-02 13:11:59'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 11
)
,
    'BM20261122000253',
    'INTEREST',
    678.34,
    'INR',
    'COMPLETED',
    'NEFT',
    'Quarterly interest payment',
    '2025-10-05 19:25:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    'BM20261122000254',
    'DEPOSIT',
    114271.19,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Account funding',
    '2026-01-31 06:03:47'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 100
)
,
    NULL,
    'BM20261122000255',
    'LOAN_REPAYMENT',
    27717.93,
    'INR',
    'COMPLETED',
    'ATM',
    'Loan repayment received',
    '2026-07-14 05:13:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
,
    NULL,
    'BM20261122000256',
    'LOAN_REPAYMENT',
    49345.99,
    'INR',
    'COMPLETED',
    'NEFT',
    'Loan repayment received',
    '2026-06-28 01:29:34'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    NULL,
    'BM20261122000257',
    'FEE',
    49.85,
    'INR',
    'PENDING',
    'NEFT',
    'Account maintenance charges',
    '2025-07-24 13:49:55'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
,
    NULL,
    'BM20261122000258',
    'FEE',
    894.20,
    'INR',
    'COMPLETED',
    'NEFT',
    'Transaction processing fee',
    '2026-06-08 18:25:59'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 121
)
,
    'BM20261122000259',
    'TRANSFER',
    152440.84,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account to account transfer',
    '2024-11-26 12:14:41'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 121
)
,
    'BM20261122000260',
    'TRANSFER',
    99706.26,
    'INR',
    'COMPLETED',
    'RTGS',
    'Mobile banking transfer',
    '2025-04-03 21:32:17'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    'BM20261122000261',
    'LOAN_DISBURSEMENT',
    393622.96,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Personal loan amount disbursed',
    '2026-09-30 11:29:41'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    'BM20261122000262',
    'FEE',
    632.73,
    'INR',
    'COMPLETED',
    'RTGS',
    'Transaction processing fee',
    '2026-06-23 23:55:19'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 105
)
,
    'BM20261122000263',
    'LOAN_DISBURSEMENT',
    63848.81,
    'INR',
    'PENDING',
    'NEFT',
    'Business loan disbursement',
    '2025-09-20 03:13:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 132
)
,
    NULL,
    'BM20261122000264',
    'WITHDRAWAL',
    20577.83,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cash withdrawal',
    '2026-09-20 03:42:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'BM20261122000265',
    'FEE',
    331.80,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Bank service charges',
    '2025-11-01 21:19:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    NULL,
    'BM20261122000266',
    'FEE',
    348.90,
    'INR',
    'COMPLETED',
    'UPI',
    'Account maintenance charges',
    '2025-03-07 15:06:42'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 125
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
,
    'BM20261122000267',
    'TRANSFER',
    167646.95,
    'INR',
    'COMPLETED',
    'UPI',
    'UPI fund transfer',
    '2026-01-31 01:11:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 139
)
,
    'BM20261122000268',
    'TRANSFER',
    168366.03,
    'INR',
    'FAILED',
    'UPI',
    'UPI fund transfer',
    '2026-02-01 04:18:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    'BM20261122000269',
    'INTEREST',
    4093.70,
    'INR',
    'FAILED',
    'ONLINE',
    'Monthly interest credit',
    '2026-01-29 07:12:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    'BM20261122000270',
    'DEPOSIT',
    69599.52,
    'INR',
    'COMPLETED',
    'UPI',
    'Cheque deposit',
    '2025-07-20 00:56:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    NULL,
    'BM20261122000271',
    'FEE',
    699.21,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account maintenance charges',
    '2026-03-19 06:53:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    'BM20261122000272',
    'LOAN_DISBURSEMENT',
    124089.91,
    'INR',
    'COMPLETED',
    'NEFT',
    'Personal loan amount disbursed',
    '2025-07-27 05:04:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    NULL,
    'BM20261122000273',
    'FEE',
    978.13,
    'INR',
    'COMPLETED',
    'IMPS',
    'Bank service charges',
    '2025-07-21 09:03:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    'BM20261122000274',
    'TRANSFER',
    85981.89,
    'INR',
    'COMPLETED',
    'ATM',
    'Account to account transfer',
    '2025-01-23 11:50:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'BM20261122000275',
    'WITHDRAWAL',
    20952.46,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Branch cash withdrawal',
    '2025-10-11 14:42:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    'BM20261122000276',
    'LOAN_REPAYMENT',
    46338.97,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Loan repayment received',
    '2026-01-20 12:03:41'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 129
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 119
)
,
    'BM20261122000277',
    'TRANSFER',
    136577.55,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Mobile banking transfer',
    '2025-07-05 03:51:15'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    'BM20261122000278',
    'WITHDRAWAL',
    40459.81,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cash withdrawal',
    '2025-01-27 23:22:24'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 103
)
,
    'BM20261122000279',
    'LOAN_DISBURSEMENT',
    175184.97,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Home loan amount disbursed',
    '2026-05-26 10:29:45'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    NULL,
    'BM20261122000280',
    'FEE',
    334.65,
    'INR',
    'COMPLETED',
    'ATM',
    'Bank service charges',
    '2026-05-17 03:37:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    'BM20261122000281',
    'WITHDRAWAL',
    440.82,
    'INR',
    'COMPLETED',
    'IMPS',
    'Branch cash withdrawal',
    '2026-02-21 20:44:20'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    'BM20261122000282',
    'LOAN_DISBURSEMENT',
    290709.90,
    'INR',
    'COMPLETED',
    'NEFT',
    'Business loan disbursement',
    '2024-12-13 00:08:12'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 30
)
,
    'BM20261122000283',
    'DEPOSIT',
    93346.30,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Cheque deposit',
    '2024-12-01 21:25:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'BM20261122000284',
    'TRANSFER',
    184580.32,
    'INR',
    'COMPLETED',
    'ONLINE',
    'UPI fund transfer',
    '2025-07-21 03:09:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'BM20261122000285',
    'LOAN_DISBURSEMENT',
    279124.91,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Business loan disbursement',
    '2025-01-11 00:47:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    'BM20261122000286',
    'LOAN_REPAYMENT',
    29992.82,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Monthly loan installment',
    '2025-08-21 13:30:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 137
)
,
    NULL,
    'BM20261122000287',
    'FEE',
    121.09,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Account maintenance charges',
    '2026-04-28 11:53:19'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 149
)
,
    NULL,
    'BM20261122000288',
    'WITHDRAWAL',
    16473.07,
    'INR',
    'COMPLETED',
    'ATM',
    'ATM cash withdrawal',
    '2024-12-26 01:15:42'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 131
)
,
    'BM20261122000289',
    'DEPOSIT',
    179828.43,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Account funding',
    '2025-08-15 03:56:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 65
)
,
    'BM20261122000290',
    'INTEREST',
    2823.92,
    'INR',
    'COMPLETED',
    'UPI',
    'Savings account interest credited',
    '2026-10-30 18:19:27'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 138
)
,
    'BM20261122000291',
    'LOAN_DISBURSEMENT',
    116771.64,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2025-12-05 06:25:07'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000292',
    'DEPOSIT',
    197234.38,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2025-09-30 02:11:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 138
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000293',
    'TRANSFER',
    297860.55,
    'INR',
    'COMPLETED',
    'RTGS',
    'Mobile banking transfer',
    '2025-11-03 05:49:06'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 0
)
,
    'BM20261122000294',
    'DEPOSIT',
    36105.49,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Cash deposited at bank branch',
    '2026-07-15 00:37:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 58
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'BM20261122000295',
    'TRANSFER',
    139169.67,
    'INR',
    'COMPLETED',
    'RTGS',
    'UPI fund transfer',
    '2025-05-26 18:55:52'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    'BM20261122000296',
    'TRANSFER',
    46958.85,
    'INR',
    'COMPLETED',
    'ATM',
    'Online fund transfer',
    '2026-10-20 17:28:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 102
)
,
    'BM20261122000297',
    'DEPOSIT',
    20628.89,
    'INR',
    'PENDING',
    'BRANCH',
    'Account funding',
    '2026-03-17 07:07:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
,
    NULL,
    'BM20261122000298',
    'WITHDRAWAL',
    27034.01,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Cash withdrawal',
    '2026-07-01 14:23:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    'BM20261122000299',
    'LOAN_REPAYMENT',
    45861.65,
    'INR',
    'COMPLETED',
    'NEFT',
    'EMI payment',
    '2026-03-24 21:45:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'BM20261122000300',
    'FEE',
    228.83,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Transaction processing fee',
    '2025-04-30 11:11:54'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    'BM20261122000301',
    'LOAN_DISBURSEMENT',
    219328.29,
    'INR',
    'COMPLETED',
    'NEFT',
    'Home loan amount disbursed',
    '2025-02-01 18:51:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 121
)
,
    'BM20261122000302',
    'LOAN_DISBURSEMENT',
    213999.07,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2026-05-17 13:09:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
,
    NULL,
    'BM20261122000303',
    'LOAN_REPAYMENT',
    11654.56,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Loan repayment received',
    '2025-08-05 06:38:32'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
,
    'BM20261122000304',
    'INTEREST',
    2790.86,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Monthly interest credit',
    '2026-03-06 01:20:13'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    'BM20261122000305',
    'DEPOSIT',
    184484.11,
    'INR',
    'COMPLETED',
    'ATM',
    'Cheque deposit',
    '2025-05-23 01:48:18'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
,
    'BM20261122000306',
    'INTEREST',
    3371.62,
    'INR',
    'COMPLETED',
    'ATM',
    'Savings account interest credited',
    '2026-05-13 11:20:49'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
,
    'BM20261122000307',
    'INTEREST',
    1052.36,
    'INR',
    'FAILED',
    'UPI',
    'Monthly interest credit',
    '2026-11-07 01:01:42'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
,
    'BM20261122000308',
    'DEPOSIT',
    149502.41,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account funding',
    '2024-12-09 10:44:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    'BM20261122000309',
    'WITHDRAWAL',
    27648.76,
    'INR',
    'COMPLETED',
    'RTGS',
    'ATM cash withdrawal',
    '2025-08-01 13:18:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
,
    'BM20261122000310',
    'TRANSFER',
    108213.56,
    'INR',
    'COMPLETED',
    'IMPS',
    'Mobile banking transfer',
    '2026-08-13 15:38:47'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000311',
    'TRANSFER',
    124472.09,
    'INR',
    'COMPLETED',
    'MOBILE',
    'UPI fund transfer',
    '2026-06-26 08:08:59'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 127
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 140
)
,
    'BM20261122000312',
    'TRANSFER',
    46147.22,
    'INR',
    'COMPLETED',
    'RTGS',
    'Mobile banking transfer',
    '2025-04-17 23:47:36'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    'BM20261122000313',
    'TRANSFER',
    229126.51,
    'INR',
    'COMPLETED',
    'IMPS',
    'Online fund transfer',
    '2025-08-08 02:36:54'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    'BM20261122000314',
    'LOAN_DISBURSEMENT',
    277807.70,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Personal loan amount disbursed',
    '2025-02-03 06:36:06'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'BM20261122000315',
    'LOAN_REPAYMENT',
    42411.52,
    'INR',
    'FAILED',
    'BRANCH',
    'EMI payment',
    '2026-11-15 17:43:31'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    'BM20261122000316',
    'WITHDRAWAL',
    3491.60,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Cash withdrawal',
    '2025-06-22 16:08:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    NULL,
    'BM20261122000317',
    'FEE',
    641.35,
    'INR',
    'FAILED',
    'IMPS',
    'Account maintenance charges',
    '2025-01-15 14:58:40'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    'BM20261122000318',
    'FEE',
    556.13,
    'INR',
    'PENDING',
    'SYSTEM',
    'Account maintenance charges',
    '2026-02-13 13:14:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    NULL,
    'BM20261122000319',
    'FEE',
    815.03,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Account maintenance charges',
    '2026-08-05 05:14:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    'BM20261122000320',
    'WITHDRAWAL',
    9677.41,
    'INR',
    'COMPLETED',
    'NEFT',
    'ATM cash withdrawal',
    '2026-02-21 18:17:22'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    'BM20261122000321',
    'INTEREST',
    2300.40,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Savings account interest credited',
    '2026-01-19 05:48:18'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    'BM20261122000322',
    'INTEREST',
    1902.53,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Savings account interest credited',
    '2025-02-08 08:23:46'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    'BM20261122000323',
    'INTEREST',
    4228.20,
    'INR',
    'COMPLETED',
    'NEFT',
    'Savings account interest credited',
    '2025-04-22 05:16:05'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    'BM20261122000324',
    'WITHDRAWAL',
    10649.71,
    'INR',
    'COMPLETED',
    'IMPS',
    'Branch cash withdrawal',
    '2026-02-18 07:02:42'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    'BM20261122000325',
    'TRANSFER',
    269843.84,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Online fund transfer',
    '2026-05-22 21:17:24'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 144
)
,
    NULL,
    'BM20261122000326',
    'LOAN_REPAYMENT',
    41124.19,
    'INR',
    'COMPLETED',
    'ATM',
    'Monthly loan installment',
    '2026-01-20 02:49:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'BM20261122000327',
    'FEE',
    836.30,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Transaction processing fee',
    '2025-12-17 18:45:53'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
,
    'BM20261122000328',
    'LOAN_DISBURSEMENT',
    48429.57,
    'INR',
    'COMPLETED',
    'NEFT',
    'Personal loan amount disbursed',
    '2026-09-29 05:11:01'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'BM20261122000329',
    'LOAN_REPAYMENT',
    4262.90,
    'INR',
    'COMPLETED',
    'RTGS',
    'Loan repayment received',
    '2025-12-23 07:39:41'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 149
)
,
    'BM20261122000330',
    'INTEREST',
    1148.41,
    'INR',
    'COMPLETED',
    'RTGS',
    'Monthly interest credit',
    '2025-09-06 01:58:39'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
,
    'BM20261122000331',
    'INTEREST',
    437.61,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Quarterly interest payment',
    '2024-11-22 06:03:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    'BM20261122000332',
    'WITHDRAWAL',
    19062.00,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cash withdrawal',
    '2025-10-19 21:12:37'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    'BM20261122000333',
    'DEPOSIT',
    1536.45,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash deposited at bank branch',
    '2026-02-19 05:01:05'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    'BM20261122000334',
    'WITHDRAWAL',
    21605.88,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Cash withdrawal',
    '2025-10-01 04:58:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 105
)
,
    'BM20261122000335',
    'TRANSFER',
    166488.83,
    'INR',
    'COMPLETED',
    'NEFT',
    'UPI fund transfer',
    '2025-10-24 08:17:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'BM20261122000336',
    'LOAN_REPAYMENT',
    4692.63,
    'INR',
    'FAILED',
    'MOBILE',
    'EMI payment',
    '2025-04-15 13:46:02'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
,
    'BM20261122000337',
    'INTEREST',
    855.81,
    'INR',
    'COMPLETED',
    'UPI',
    'Savings account interest credited',
    '2025-07-06 03:25:37'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'BM20261122000338',
    'INTEREST',
    1387.05,
    'INR',
    'COMPLETED',
    'ATM',
    'Monthly interest credit',
    '2025-11-17 23:34:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    'BM20261122000339',
    'LOAN_DISBURSEMENT',
    252943.19,
    'INR',
    'COMPLETED',
    'IMPS',
    'Personal loan amount disbursed',
    '2026-08-05 03:48:26'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 110
)
,
    'BM20261122000340',
    'INTEREST',
    1667.76,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly interest credit',
    '2025-08-28 20:33:10'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    'BM20261122000341',
    'FEE',
    144.76,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Bank service charges',
    '2025-07-19 21:18:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
,
    'BM20261122000342',
    'TRANSFER',
    87788.72,
    'INR',
    'COMPLETED',
    'IMPS',
    'Mobile banking transfer',
    '2025-04-11 23:54:49'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'BM20261122000343',
    'LOAN_REPAYMENT',
    39400.39,
    'INR',
    'COMPLETED',
    'MOBILE',
    'EMI payment',
    '2025-03-25 12:52:28'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
,
    NULL,
    'BM20261122000344',
    'LOAN_REPAYMENT',
    27729.91,
    'INR',
    'FAILED',
    'IMPS',
    'Loan repayment received',
    '2024-11-27 01:06:25'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    'BM20261122000345',
    'LOAN_REPAYMENT',
    34795.35,
    'INR',
    'COMPLETED',
    'RTGS',
    'EMI payment',
    '2025-01-01 14:33:40'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 114
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    'BM20261122000346',
    'TRANSFER',
    72985.34,
    'INR',
    'COMPLETED',
    'RTGS',
    'UPI fund transfer',
    '2025-11-01 06:02:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    'BM20261122000347',
    'FEE',
    511.55,
    'INR',
    'FAILED',
    'RTGS',
    'Transaction processing fee',
    '2025-05-15 07:24:06'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    NULL,
    'BM20261122000348',
    'LOAN_REPAYMENT',
    27076.85,
    'INR',
    'COMPLETED',
    'ATM',
    'Monthly loan installment',
    '2026-08-02 23:42:08'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    'BM20261122000349',
    'LOAN_DISBURSEMENT',
    310212.17,
    'INR',
    'COMPLETED',
    'RTGS',
    'Personal loan amount disbursed',
    '2025-12-17 17:04:04'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 147
)
,
    'BM20261122000350',
    'DEPOSIT',
    52118.30,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Customer cash deposit',
    '2025-04-29 11:36:15'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    'BM20261122000351',
    'INTEREST',
    1876.86,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Quarterly interest payment',
    '2026-06-20 20:10:49'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'BM20261122000352',
    'DEPOSIT',
    59438.73,
    'INR',
    'FAILED',
    'ATM',
    'Cheque deposit',
    '2026-07-27 03:34:55'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
,
    'BM20261122000353',
    'TRANSFER',
    136872.12,
    'INR',
    'COMPLETED',
    'IMPS',
    'UPI fund transfer',
    '2025-11-30 15:24:13'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    'BM20261122000354',
    'TRANSFER',
    20618.71,
    'INR',
    'PENDING',
    'ATM',
    'Online fund transfer',
    '2026-10-29 20:14:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    NULL,
    'BM20261122000355',
    'FEE',
    182.71,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Bank service charges',
    '2025-09-11 15:55:02'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 50
)
,
    'BM20261122000356',
    'LOAN_DISBURSEMENT',
    100381.37,
    'INR',
    'COMPLETED',
    'RTGS',
    'Home loan amount disbursed',
    '2025-10-13 07:40:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    'BM20261122000357',
    'FEE',
    435.26,
    'INR',
    'PENDING',
    'MOBILE',
    'Transaction processing fee',
    '2026-04-25 22:36:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 117
)
,
    'BM20261122000358',
    'DEPOSIT',
    160000.72,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash deposited at bank branch',
    '2025-12-24 01:33:54'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 100
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
,
    'BM20261122000359',
    'TRANSFER',
    201375.08,
    'INR',
    'COMPLETED',
    'NEFT',
    'Mobile banking transfer',
    '2025-03-20 18:35:25'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000360',
    'TRANSFER',
    253732.58,
    'INR',
    'COMPLETED',
    'UPI',
    'Mobile banking transfer',
    '2025-03-02 11:15:10'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
,
    'BM20261122000361',
    'DEPOSIT',
    48095.26,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account funding',
    '2024-12-12 03:35:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 137
)
,
    'BM20261122000362',
    'INTEREST',
    2986.16,
    'INR',
    'COMPLETED',
    'RTGS',
    'Monthly interest credit',
    '2026-05-15 15:01:16'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    'BM20261122000363',
    'LOAN_DISBURSEMENT',
    466040.52,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Personal loan amount disbursed',
    '2025-07-08 22:13:26'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    'BM20261122000364',
    'TRANSFER',
    252674.57,
    'INR',
    'COMPLETED',
    'NEFT',
    'UPI fund transfer',
    '2026-11-12 15:05:46'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 125
)
,
    NULL,
    'BM20261122000365',
    'FEE',
    510.38,
    'INR',
    'COMPLETED',
    'IMPS',
    'Account maintenance charges',
    '2025-09-22 16:34:48'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'BM20261122000366',
    'DEPOSIT',
    113296.86,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Customer cash deposit',
    '2026-01-27 07:32:59'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 28
)
,
    NULL,
    'BM20261122000367',
    'FEE',
    295.78,
    'INR',
    'COMPLETED',
    'IMPS',
    'Transaction processing fee',
    '2025-05-08 14:08:32'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
,
    'BM20261122000368',
    'DEPOSIT',
    53943.84,
    'INR',
    'COMPLETED',
    'NEFT',
    'Customer cash deposit',
    '2025-05-16 07:13:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 115
)
,
    'BM20261122000369',
    'INTEREST',
    521.06,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Quarterly interest payment',
    '2026-01-22 07:34:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    'BM20261122000370',
    'TRANSFER',
    258728.79,
    'INR',
    'COMPLETED',
    'ATM',
    'Online fund transfer',
    '2026-03-25 01:05:55'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    NULL,
    'BM20261122000371',
    'FEE',
    147.84,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Transaction processing fee',
    '2026-09-22 11:59:04'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 131
)
,
    'BM20261122000372',
    'TRANSFER',
    179258.88,
    'INR',
    'COMPLETED',
    'UPI',
    'Account to account transfer',
    '2026-01-29 11:53:15'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    'BM20261122000373',
    'WITHDRAWAL',
    48142.32,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Branch cash withdrawal',
    '2026-02-11 08:51:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 125
)
,
    NULL,
    'BM20261122000374',
    'LOAN_REPAYMENT',
    7068.20,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly loan installment',
    '2026-03-13 18:26:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'BM20261122000375',
    'FEE',
    636.08,
    'INR',
    'COMPLETED',
    'RTGS',
    'Bank service charges',
    '2025-08-17 05:59:26'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
,
    NULL,
    'BM20261122000376',
    'FEE',
    752.30,
    'INR',
    'COMPLETED',
    'NEFT',
    'Transaction processing fee',
    '2025-08-13 14:58:16'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    'BM20261122000377',
    'DEPOSIT',
    173847.10,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash deposited at bank branch',
    '2025-08-09 09:37:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    NULL,
    'BM20261122000378',
    'LOAN_REPAYMENT',
    26954.01,
    'INR',
    'COMPLETED',
    'RTGS',
    'Loan repayment received',
    '2026-04-19 14:43:41'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
,
    NULL,
    'BM20261122000379',
    'LOAN_REPAYMENT',
    14537.86,
    'INR',
    'COMPLETED',
    'ONLINE',
    'EMI payment',
    '2025-04-21 15:04:10'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    'BM20261122000380',
    'LOAN_REPAYMENT',
    2896.26,
    'INR',
    'COMPLETED',
    'IMPS',
    'Loan repayment received',
    '2026-11-06 04:13:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    'BM20261122000381',
    'INTEREST',
    13.37,
    'INR',
    'FAILED',
    'MOBILE',
    'Savings account interest credited',
    '2024-12-17 03:56:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    'BM20261122000382',
    'LOAN_REPAYMENT',
    46669.92,
    'INR',
    'COMPLETED',
    'NEFT',
    'EMI payment',
    '2026-03-11 05:44:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
,
    'BM20261122000383',
    'LOAN_DISBURSEMENT',
    91107.29,
    'INR',
    'COMPLETED',
    'UPI',
    'Business loan disbursement',
    '2024-12-06 00:12:55'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'BM20261122000384',
    'DEPOSIT',
    140887.76,
    'INR',
    'PENDING',
    'IMPS',
    'Account funding',
    '2026-09-04 03:54:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    'BM20261122000385',
    'DEPOSIT',
    2108.48,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash deposited at bank branch',
    '2025-09-16 03:55:40'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    'BM20261122000386',
    'WITHDRAWAL',
    19215.19,
    'INR',
    'COMPLETED',
    'ATM',
    'ATM cash withdrawal',
    '2026-08-08 21:19:53'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    NULL,
    'BM20261122000387',
    'WITHDRAWAL',
    19197.78,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Branch cash withdrawal',
    '2025-02-04 03:32:20'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    'BM20261122000388',
    'FEE',
    18.39,
    'INR',
    'COMPLETED',
    'IMPS',
    'Bank service charges',
    '2025-11-28 00:58:59'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    'BM20261122000389',
    'FEE',
    689.70,
    'INR',
    'COMPLETED',
    'ATM',
    'Transaction processing fee',
    '2026-08-12 03:38:33'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'BM20261122000390',
    'LOAN_DISBURSEMENT',
    198175.64,
    'INR',
    'FAILED',
    'NEFT',
    'Business loan disbursement',
    '2026-07-01 23:43:07'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    'BM20261122000391',
    'DEPOSIT',
    50009.32,
    'INR',
    'COMPLETED',
    'UPI',
    'Customer cash deposit',
    '2024-12-15 07:45:49'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    'BM20261122000392',
    'FEE',
    610.86,
    'INR',
    'COMPLETED',
    'RTGS',
    'Account maintenance charges',
    '2026-01-23 09:12:50'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    'BM20261122000393',
    'INTEREST',
    1935.57,
    'INR',
    'COMPLETED',
    'ATM',
    'Quarterly interest payment',
    '2025-05-31 08:18:03'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'BM20261122000394',
    'WITHDRAWAL',
    19403.23,
    'INR',
    'COMPLETED',
    'RTGS',
    'ATM cash withdrawal',
    '2025-11-12 12:50:52'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    'BM20261122000395',
    'LOAN_REPAYMENT',
    4113.10,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Monthly loan installment',
    '2026-02-27 00:53:07'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 102
)
,
    NULL,
    'BM20261122000396',
    'LOAN_REPAYMENT',
    20199.76,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Monthly loan installment',
    '2025-09-22 17:19:06'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
,
    'BM20261122000397',
    'LOAN_DISBURSEMENT',
    272916.76,
    'INR',
    'COMPLETED',
    'UPI',
    'Business loan disbursement',
    '2026-08-28 21:27:24'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    'BM20261122000398',
    'WITHDRAWAL',
    48718.24,
    'INR',
    'COMPLETED',
    'NEFT',
    'ATM cash withdrawal',
    '2025-10-17 11:23:19'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    'BM20261122000399',
    'LOAN_DISBURSEMENT',
    224368.16,
    'INR',
    'FAILED',
    'MOBILE',
    'Home loan amount disbursed',
    '2026-09-23 23:50:20'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    'BM20261122000400',
    'DEPOSIT',
    90947.68,
    'INR',
    'COMPLETED',
    'UPI',
    'Cash deposited at bank branch',
    '2025-01-08 08:46:52'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 133
)
,
    'BM20261122000401',
    'DEPOSIT',
    141726.17,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cheque deposit',
    '2025-07-01 20:07:01'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    NULL,
    'BM20261122000402',
    'WITHDRAWAL',
    18656.28,
    'INR',
    'COMPLETED',
    'UPI',
    'ATM cash withdrawal',
    '2026-07-25 07:40:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    'BM20261122000403',
    'TRANSFER',
    157394.34,
    'INR',
    'COMPLETED',
    'ATM',
    'Account to account transfer',
    '2025-07-01 16:10:01'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    'BM20261122000404',
    'INTEREST',
    4298.21,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Monthly interest credit',
    '2026-03-06 04:59:37'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    'BM20261122000405',
    'LOAN_DISBURSEMENT',
    66513.47,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Personal loan amount disbursed',
    '2026-10-08 08:17:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 107
)
,
    'BM20261122000406',
    'INTEREST',
    1826.24,
    'INR',
    'FAILED',
    'ONLINE',
    'Savings account interest credited',
    '2026-10-16 12:36:39'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'BM20261122000407',
    'TRANSFER',
    74854.82,
    'INR',
    'FAILED',
    'NEFT',
    'Account to account transfer',
    '2026-02-18 05:54:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 102
)
,
    NULL,
    'BM20261122000408',
    'FEE',
    676.59,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account maintenance charges',
    '2025-06-12 07:04:05'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000409',
    'INTEREST',
    4331.50,
    'INR',
    'COMPLETED',
    'UPI',
    'Quarterly interest payment',
    '2025-12-22 05:35:42'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 118
)
,
    'BM20261122000410',
    'DEPOSIT',
    74099.41,
    'INR',
    'COMPLETED',
    'UPI',
    'Cheque deposit',
    '2025-02-22 23:54:29'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    'BM20261122000411',
    'FEE',
    972.14,
    'INR',
    'REVERSED',
    'MOBILE',
    'Account maintenance charges',
    '2025-05-11 23:48:55'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
,
    'BM20261122000412',
    'INTEREST',
    129.31,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Monthly interest credit',
    '2025-12-14 08:41:13'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    'BM20261122000413',
    'LOAN_DISBURSEMENT',
    160680.21,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Personal loan amount disbursed',
    '2025-09-18 14:49:33'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'BM20261122000414',
    'LOAN_DISBURSEMENT',
    147114.38,
    'INR',
    'PENDING',
    'MOBILE',
    'Home loan amount disbursed',
    '2025-06-07 17:42:04'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    'BM20261122000415',
    'LOAN_DISBURSEMENT',
    51602.18,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Business loan disbursement',
    '2025-02-07 18:22:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    'BM20261122000416',
    'FEE',
    71.66,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Bank service charges',
    '2026-03-24 22:07:14'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'BM20261122000417',
    'LOAN_REPAYMENT',
    19951.16,
    'INR',
    'COMPLETED',
    'NEFT',
    'Monthly loan installment',
    '2025-12-31 16:15:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    'BM20261122000418',
    'DEPOSIT',
    188739.16,
    'INR',
    'COMPLETED',
    'ATM',
    'Account funding',
    '2026-06-16 04:53:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 78
)
,
    'BM20261122000419',
    'INTEREST',
    1577.03,
    'INR',
    'COMPLETED',
    'NEFT',
    'Quarterly interest payment',
    '2026-04-23 16:17:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 55
)
,
    'BM20261122000420',
    'TRANSFER',
    255818.41,
    'INR',
    'COMPLETED',
    'UPI',
    'Mobile banking transfer',
    '2024-11-30 10:46:28'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
,
    NULL,
    'BM20261122000421',
    'WITHDRAWAL',
    4651.52,
    'INR',
    'COMPLETED',
    'NEFT',
    'Branch cash withdrawal',
    '2025-10-12 14:02:44'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 142
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 140
)
,
    'BM20261122000422',
    'TRANSFER',
    78419.95,
    'INR',
    'REVERSED',
    'BRANCH',
    'Online fund transfer',
    '2025-10-03 16:16:34'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    'BM20261122000423',
    'DEPOSIT',
    92677.63,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Customer cash deposit',
    '2026-07-21 08:18:17'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    'BM20261122000424',
    'WITHDRAWAL',
    9986.84,
    'INR',
    'COMPLETED',
    'ATM',
    'Cash withdrawal',
    '2025-04-04 11:24:01'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
,
    'BM20261122000425',
    'DEPOSIT',
    199433.70,
    'INR',
    'COMPLETED',
    'IMPS',
    'Cash deposited at bank branch',
    '2026-07-14 05:23:29'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
,
    'BM20261122000426',
    'DEPOSIT',
    188484.99,
    'INR',
    'COMPLETED',
    'RTGS',
    'Account funding',
    '2025-10-13 14:40:36'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 114
)
,
    'BM20261122000427',
    'LOAN_DISBURSEMENT',
    219065.37,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Personal loan amount disbursed',
    '2026-02-13 22:33:03'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 140
)
,
    'BM20261122000428',
    'DEPOSIT',
    123014.26,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2025-06-29 17:44:24'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    'BM20261122000429',
    'DEPOSIT',
    18000.45,
    'INR',
    'COMPLETED',
    'RTGS',
    'Customer cash deposit',
    '2026-05-01 09:20:31'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
,
    'BM20261122000430',
    'LOAN_DISBURSEMENT',
    497102.77,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Business loan disbursement',
    '2025-10-26 19:39:55'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    'BM20261122000431',
    'LOAN_REPAYMENT',
    24491.63,
    'INR',
    'FAILED',
    'SYSTEM',
    'Monthly loan installment',
    '2025-12-27 18:35:59'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    'BM20261122000432',
    'DEPOSIT',
    64116.07,
    'INR',
    'COMPLETED',
    'UPI',
    'Cheque deposit',
    '2026-09-23 15:34:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    NULL,
    'BM20261122000433',
    'LOAN_REPAYMENT',
    29407.45,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Loan repayment received',
    '2026-08-11 23:42:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 99
)
,
    NULL,
    'BM20261122000434',
    'FEE',
    818.12,
    'INR',
    'FAILED',
    'BRANCH',
    'Bank service charges',
    '2026-04-11 11:46:47'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    'BM20261122000435',
    'LOAN_REPAYMENT',
    49581.33,
    'INR',
    'COMPLETED',
    'MOBILE',
    'EMI payment',
    '2025-03-25 21:09:43'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 126
)
,
    'BM20261122000436',
    'DEPOSIT',
    140838.85,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cheque deposit',
    '2025-04-25 01:53:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    NULL,
    'BM20261122000437',
    'WITHDRAWAL',
    24572.78,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Branch cash withdrawal',
    '2025-03-16 00:46:25'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    'BM20261122000438',
    'INTEREST',
    13.41,
    'INR',
    'FAILED',
    'MOBILE',
    'Quarterly interest payment',
    '2026-07-11 20:20:01'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 93
)
,
    'BM20261122000439',
    'DEPOSIT',
    4871.62,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Cash deposited at bank branch',
    '2026-07-31 13:34:42'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'BM20261122000440',
    'TRANSFER',
    211509.13,
    'INR',
    'COMPLETED',
    'ATM',
    'Online fund transfer',
    '2025-12-12 21:45:12'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    'BM20261122000441',
    'LOAN_DISBURSEMENT',
    474859.83,
    'INR',
    'COMPLETED',
    'IMPS',
    'Business loan disbursement',
    '2025-01-26 21:11:18'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    'BM20261122000442',
    'FEE',
    696.62,
    'INR',
    'FAILED',
    'NEFT',
    'Bank service charges',
    '2026-04-07 11:17:50'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 100
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 145
)
,
    'BM20261122000443',
    'TRANSFER',
    220331.49,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Account to account transfer',
    '2026-11-20 11:53:02'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    NULL,
    'BM20261122000444',
    'WITHDRAWAL',
    30159.19,
    'INR',
    'FAILED',
    'MOBILE',
    'ATM cash withdrawal',
    '2025-02-05 12:08:57'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'BM20261122000445',
    'WITHDRAWAL',
    16625.30,
    'INR',
    'COMPLETED',
    'NEFT',
    'Branch cash withdrawal',
    '2025-12-30 02:37:39'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    'BM20261122000446',
    'LOAN_DISBURSEMENT',
    323160.32,
    'INR',
    'COMPLETED',
    'IMPS',
    'Personal loan amount disbursed',
    '2026-11-10 23:05:03'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    'BM20261122000447',
    'LOAN_DISBURSEMENT',
    43219.44,
    'INR',
    'COMPLETED',
    'ATM',
    'Home loan amount disbursed',
    '2026-11-21 06:59:14'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'BM20261122000448',
    'LOAN_DISBURSEMENT',
    215630.08,
    'INR',
    'COMPLETED',
    'RTGS',
    'Business loan disbursement',
    '2025-07-05 18:57:06'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 18
)
,
    'BM20261122000449',
    'INTEREST',
    516.13,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Savings account interest credited',
    '2026-06-08 16:18:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
,
    'BM20261122000450',
    'TRANSFER',
    6513.36,
    'INR',
    'COMPLETED',
    'ATM',
    'Online fund transfer',
    '2026-09-07 20:17:43'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 123
)
,
    'BM20261122000451',
    'LOAN_DISBURSEMENT',
    46751.19,
    'INR',
    'FAILED',
    'ATM',
    'Business loan disbursement',
    '2025-12-10 11:06:44'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000452',
    'DEPOSIT',
    86549.01,
    'INR',
    'COMPLETED',
    'RTGS',
    'Cheque deposit',
    '2026-06-15 06:47:25'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
,
    NULL,
    'BM20261122000453',
    'WITHDRAWAL',
    48722.48,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'ATM cash withdrawal',
    '2025-05-17 23:04:56'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    'BM20261122000454',
    'WITHDRAWAL',
    4886.20,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'ATM cash withdrawal',
    '2025-07-08 03:08:53'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    'BM20261122000455',
    'DEPOSIT',
    85807.39,
    'INR',
    'COMPLETED',
    'IMPS',
    'Customer cash deposit',
    '2026-05-02 05:12:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 101
)
,
    NULL,
    'BM20261122000456',
    'WITHDRAWAL',
    31945.71,
    'INR',
    'REVERSED',
    'IMPS',
    'ATM cash withdrawal',
    '2026-07-26 21:30:48'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    'BM20261122000457',
    'INTEREST',
    4475.44,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Quarterly interest payment',
    '2025-10-22 02:00:32'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    'BM20261122000458',
    'TRANSFER',
    56381.59,
    'INR',
    'PENDING',
    'IMPS',
    'Account to account transfer',
    '2025-08-02 23:09:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 138
)
,
    NULL,
    'BM20261122000459',
    'WITHDRAWAL',
    37636.53,
    'INR',
    'COMPLETED',
    'ATM',
    'ATM cash withdrawal',
    '2025-01-06 20:13:23'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 137
)
,
    NULL,
    'BM20261122000460',
    'LOAN_REPAYMENT',
    29691.46,
    'INR',
    'COMPLETED',
    'RTGS',
    'EMI payment',
    '2025-06-04 17:29:54'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    'BM20261122000461',
    'LOAN_REPAYMENT',
    46849.89,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Loan repayment received',
    '2025-07-22 21:51:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
,
    NULL,
    'BM20261122000462',
    'LOAN_REPAYMENT',
    35858.13,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Monthly loan installment',
    '2025-04-15 10:09:24'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    'BM20261122000463',
    'LOAN_REPAYMENT',
    22727.47,
    'INR',
    'FAILED',
    'ONLINE',
    'Monthly loan installment',
    '2026-04-20 01:43:24'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    'BM20261122000464',
    'INTEREST',
    401.06,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Quarterly interest payment',
    '2025-02-18 03:21:22'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
,
    'BM20261122000465',
    'LOAN_DISBURSEMENT',
    457945.23,
    'INR',
    'COMPLETED',
    'RTGS',
    'Home loan amount disbursed',
    '2025-05-01 18:16:22'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 133
)
,
    NULL,
    'BM20261122000466',
    'LOAN_REPAYMENT',
    14171.94,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Loan repayment received',
    '2024-12-04 10:03:19'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000467',
    'DEPOSIT',
    83181.26,
    'INR',
    'COMPLETED',
    'ATM',
    'Cheque deposit',
    '2026-08-05 12:15:12'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 124
)
,
    NULL,
    'BM20261122000468',
    'LOAN_REPAYMENT',
    27013.86,
    'INR',
    'COMPLETED',
    'RTGS',
    'EMI payment',
    '2026-02-24 18:47:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 102
)
,
    NULL,
    'BM20261122000469',
    'FEE',
    478.32,
    'INR',
    'COMPLETED',
    'RTGS',
    'Account maintenance charges',
    '2026-06-27 10:13:50'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    'BM20261122000470',
    'INTEREST',
    4448.98,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Quarterly interest payment',
    '2026-10-02 15:26:17'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'BM20261122000471',
    'DEPOSIT',
    67904.28,
    'INR',
    'COMPLETED',
    'UPI',
    'Customer cash deposit',
    '2026-02-07 14:50:27'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    'BM20261122000472',
    'WITHDRAWAL',
    15093.97,
    'INR',
    'COMPLETED',
    'NEFT',
    'Cash withdrawal',
    '2026-02-19 17:33:57'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    'BM20261122000473',
    'INTEREST',
    1064.84,
    'INR',
    'COMPLETED',
    'IMPS',
    'Monthly interest credit',
    '2025-06-11 19:07:35'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
,
    NULL,
    'BM20261122000474',
    'LOAN_REPAYMENT',
    8369.14,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'EMI payment',
    '2025-10-05 03:48:05'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    'BM20261122000475',
    'DEPOSIT',
    35160.60,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Account funding',
    '2026-09-23 23:39:23'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 129
)
,
    'BM20261122000476',
    'DEPOSIT',
    183647.20,
    'INR',
    'COMPLETED',
    'UPI',
    'Account funding',
    '2025-11-09 15:50:18'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 114
)
,
    'BM20261122000477',
    'LOAN_DISBURSEMENT',
    462306.05,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Personal loan amount disbursed',
    '2025-11-05 14:56:38'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    'BM20261122000478',
    'LOAN_REPAYMENT',
    23991.82,
    'INR',
    'COMPLETED',
    'NEFT',
    'Loan repayment received',
    '2026-06-07 23:19:21'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'BM20261122000479',
    'DEPOSIT',
    77619.85,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Customer cash deposit',
    '2026-04-09 09:10:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 2
)
,
    'BM20261122000480',
    'TRANSFER',
    195650.41,
    'INR',
    'COMPLETED',
    'BRANCH',
    'Online fund transfer',
    '2025-07-25 03:55:22'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 117
)
,
    'BM20261122000481',
    'TRANSFER',
    182698.99,
    'INR',
    'FAILED',
    'UPI',
    'Mobile banking transfer',
    '2025-09-14 19:01:59'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 1
)
,
    NULL,
    'BM20261122000482',
    'WITHDRAWAL',
    23388.23,
    'INR',
    'COMPLETED',
    'RTGS',
    'Branch cash withdrawal',
    '2025-04-03 05:00:54'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
,
    'BM20261122000483',
    'LOAN_DISBURSEMENT',
    483577.87,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Home loan amount disbursed',
    '2025-01-28 11:07:18'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'BM20261122000484',
    'LOAN_DISBURSEMENT',
    62971.22,
    'INR',
    'COMPLETED',
    'UPI',
    'Home loan amount disbursed',
    '2025-02-04 20:54:08'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 132
)
,
    'BM20261122000485',
    'LOAN_DISBURSEMENT',
    358435.95,
    'INR',
    'COMPLETED',
    'UPI',
    'Personal loan amount disbursed',
    '2026-05-14 03:16:53'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    'BM20261122000486',
    'DEPOSIT',
    161183.25,
    'INR',
    'COMPLETED',
    'RTGS',
    'Cash deposited at bank branch',
    '2025-01-14 21:06:16'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 9
)
,
    'BM20261122000487',
    'LOAN_DISBURSEMENT',
    253712.69,
    'INR',
    'COMPLETED',
    'RTGS',
    'Business loan disbursement',
    '2025-10-03 18:36:13'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    'BM20261122000488',
    'LOAN_DISBURSEMENT',
    497429.33,
    'INR',
    'COMPLETED',
    'NEFT',
    'Business loan disbursement',
    '2024-11-22 00:38:39'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'BM20261122000489',
    'LOAN_REPAYMENT',
    24048.89,
    'INR',
    'FAILED',
    'NEFT',
    'EMI payment',
    '2025-06-20 21:48:37'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    'BM20261122000490',
    'FEE',
    189.32,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Transaction processing fee',
    '2026-03-02 12:23:11'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'BM20261122000491',
    'TRANSFER',
    196503.18,
    'INR',
    'COMPLETED',
    'MOBILE',
    'Mobile banking transfer',
    '2026-01-11 17:25:52'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 149
)
,
    NULL,
    'BM20261122000492',
    'FEE',
    301.11,
    'INR',
    'COMPLETED',
    'IMPS',
    'Transaction processing fee',
    '2026-09-28 09:38:33'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
,
    NULL,
    'BM20261122000493',
    'FEE',
    80.50,
    'INR',
    'COMPLETED',
    'SYSTEM',
    'Bank service charges',
    '2026-07-22 18:50:38'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 104
)
,
    'BM20261122000494',
    'INTEREST',
    279.77,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Monthly interest credit',
    '2026-04-30 20:15:50'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    'BM20261122000495',
    'INTEREST',
    724.69,
    'INR',
    'COMPLETED',
    'ONLINE',
    'Monthly interest credit',
    '2026-08-31 14:59:16'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    'BM20261122000496',
    'WITHDRAWAL',
    15739.36,
    'INR',
    'COMPLETED',
    'IMPS',
    'Branch cash withdrawal',
    '2026-02-15 01:07:00'
);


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
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
,
    NULL,
    'BM20261122000497',
    'LOAN_REPAYMENT',
    8342.54,
    'INR',
    'COMPLETED',
    'ATM',
    'EMI payment',
    '2026-07-12 10:22:03'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
,
    'BM20261122000498',
    'INTEREST',
    2022.93,
    'INR',
    'FAILED',
    'RTGS',
    'Savings account interest credited',
    '2026-11-18 07:22:00'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    'BM20261122000499',
    'LOAN_DISBURSEMENT',
    192819.69,
    'INR',
    'PENDING',
    'NEFT',
    'Business loan disbursement',
    '2025-05-28 01:48:05'
);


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
    NULL,
    
(
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    'BM20261122000500',
    'DEPOSIT',
    125524.04,
    'INR',
    'COMPLETED',
    'NEFT',
    'Account funding',
    '2026-01-07 04:02:45'
);


COMMIT;