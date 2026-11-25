
-- ==========================================================
-- BankMind AI: Synthetic Card Seed Data
-- Generated using Python
-- ==========================================================

USE bankmind_ai;

START TRANSACTION;


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1824',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2026-04-17',
    '2028-07-08',
    468094.38,
    411324.77,
    '2026-04-17 09:15:03',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 0
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0409',
    'DEBIT',
    'RUPAY',
    'INACTIVE',
    '2025-12-02',
    '2030-08-13',
    NULL,
    NULL,
    '2025-12-02 02:48:34',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 1
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4506',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-04-27',
    '2028-10-25',
    169275.48,
    147681.52,
    '2023-04-27 13:13:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 2
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4012',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-08-26',
    '2030-02-16',
    NULL,
    NULL,
    '2024-08-26 21:41:23',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 3
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3657',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2025-01-04',
    '2029-02-24',
    NULL,
    NULL,
    '2025-01-04 02:21:01',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2286',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2026-05-12',
    '2028-04-15',
    NULL,
    NULL,
    '2026-05-12 22:40:03',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1679',
    'DEBIT',
    'VISA',
    'CANCELLED',
    '2026-01-01',
    '2030-10-09',
    NULL,
    NULL,
    '2026-01-01 07:17:42',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8935',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-03-14',
    '2031-02-14',
    NULL,
    NULL,
    '2023-03-14 15:15:50',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1424',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-11-09',
    '2031-08-02',
    NULL,
    NULL,
    '2025-11-09 13:22:27',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9674',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2025-11-06',
    '2028-03-25',
    NULL,
    NULL,
    '2025-11-06 12:46:21',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 9
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6912',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2025-05-02',
    '2030-11-24',
    251876.10,
    106261.90,
    '2025-05-02 08:29:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0520',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-04-25',
    '2028-06-09',
    72764.75,
    72712.54,
    '2023-04-25 00:05:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 11
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0488',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-09-05',
    '2030-08-03',
    146186.28,
    58626.59,
    '2023-09-05 01:10:24',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1535',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-11-07',
    '2029-06-28',
    NULL,
    NULL,
    '2023-11-07 13:44:46',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3582',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2023-09-03',
    '2028-10-04',
    135454.04,
    29488.47,
    '2023-09-03 01:37:47',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3811',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2026-02-13',
    '2031-03-02',
    NULL,
    NULL,
    '2026-02-13 15:32:58',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8279',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-07-21',
    '2028-05-04',
    433104.15,
    29676.87,
    '2023-07-21 02:43:55',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9863',
    'DEBIT',
    'VISA',
    'INACTIVE',
    '2023-03-17',
    '2029-04-09',
    NULL,
    NULL,
    '2023-03-17 18:38:02',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0434',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-03-26',
    '2030-10-27',
    NULL,
    NULL,
    '2023-03-26 10:59:16',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 18
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9195',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-11-29',
    '2030-02-09',
    NULL,
    NULL,
    '2024-11-29 04:42:41',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3257',
    'DEBIT',
    'MASTERCARD',
    'INACTIVE',
    '2025-12-29',
    '2027-12-11',
    NULL,
    NULL,
    '2025-12-29 14:39:36',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8928',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-07-25',
    '2029-05-18',
    109605.46,
    38253.27,
    '2023-07-25 02:56:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6873',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-05-10',
    '2031-11-01',
    NULL,
    NULL,
    '2023-05-10 09:39:51',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3611',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-04-17',
    '2029-07-27',
    NULL,
    NULL,
    '2023-04-17 21:06:56',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7359',
    'DEBIT',
    'VISA',
    'CANCELLED',
    '2023-04-19',
    '2028-10-05',
    NULL,
    NULL,
    '2023-04-19 08:18:38',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9654',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2022-11-05',
    '2029-05-15',
    NULL,
    NULL,
    '2022-11-05 16:31:16',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4557',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-01-10',
    '2029-06-10',
    69839.04,
    23295.27,
    '2024-01-10 04:40:16',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0106',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-01-02',
    '2031-01-13',
    NULL,
    NULL,
    '2024-01-02 00:07:04',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2615',
    'CREDIT',
    'RUPAY',
    'INACTIVE',
    '2023-05-05',
    '2028-02-03',
    425567.76,
    247897.29,
    '2023-05-05 04:27:08',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 28
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6924',
    'DEBIT',
    'MASTERCARD',
    'CANCELLED',
    '2026-03-06',
    '2029-11-23',
    NULL,
    NULL,
    '2026-03-06 06:43:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5574',
    'DEBIT',
    'MASTERCARD',
    'EXPIRED',
    '2021-08-01',
    '2026-04-27',
    NULL,
    NULL,
    '2021-08-01 23:09:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 30
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4552',
    'CREDIT',
    'VISA',
    'INACTIVE',
    '2025-05-29',
    '2030-03-15',
    61153.86,
    45043.76,
    '2025-05-29 10:50:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2547',
    'DEBIT',
    'RUPAY',
    'CANCELLED',
    '2025-01-03',
    '2029-05-21',
    NULL,
    NULL,
    '2025-01-03 05:50:44',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3527',
    'DEBIT',
    'VISA',
    'CANCELLED',
    '2025-02-25',
    '2029-01-03',
    NULL,
    NULL,
    '2025-02-25 14:22:19',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5514',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2025-04-26',
    '2030-02-15',
    197717.88,
    170898.03,
    '2025-04-26 08:22:41',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1674',
    'DEBIT',
    'RUPAY',
    'INACTIVE',
    '2023-05-24',
    '2029-09-30',
    NULL,
    NULL,
    '2023-05-24 00:07:56',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1519',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-11-29',
    '2028-02-08',
    98781.15,
    42926.71,
    '2024-11-29 23:50:20',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 36
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6224',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-03-03',
    '2028-12-15',
    NULL,
    NULL,
    '2023-03-03 08:02:45',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1584',
    'DEBIT',
    'RUPAY',
    'INACTIVE',
    '2023-05-20',
    '2031-09-28',
    NULL,
    NULL,
    '2023-05-20 23:47:47',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5881',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-07-19',
    '2031-05-21',
    NULL,
    NULL,
    '2024-07-19 10:42:54',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5635',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-02-10',
    '2029-09-20',
    NULL,
    NULL,
    '2024-02-10 12:44:18',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9891',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2024-04-10',
    '2031-09-09',
    NULL,
    NULL,
    '2024-04-10 23:57:11',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 41
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4333',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2026-05-26',
    '2029-08-05',
    NULL,
    NULL,
    '2026-05-26 09:13:27',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0711',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2023-10-17',
    '2030-05-14',
    248971.91,
    53205.65,
    '2023-10-17 15:50:57',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7527',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2025-12-04',
    '2029-06-25',
    281953.40,
    178459.83,
    '2025-12-04 10:05:52',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8785',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2025-02-20',
    '2029-01-02',
    116309.28,
    5375.08,
    '2025-02-20 15:39:54',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2045',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2022-11-14',
    '2031-02-12',
    137495.86,
    95745.83,
    '2022-11-14 15:25:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6201',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2025-10-20',
    '2030-04-10',
    NULL,
    NULL,
    '2025-10-20 07:11:51',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1291',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2023-04-11',
    '2029-04-15',
    462861.51,
    56172.22,
    '2023-04-11 04:51:29',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9044',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-12-02',
    '2031-04-29',
    NULL,
    NULL,
    '2023-12-02 23:57:32',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4803',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2025-07-05',
    '2030-07-21',
    NULL,
    NULL,
    '2025-07-05 14:16:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 50
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5925',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-06-24',
    '2030-08-10',
    NULL,
    NULL,
    '2023-06-24 20:15:17',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9459',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-11-16',
    '2029-10-09',
    NULL,
    NULL,
    '2024-11-16 10:57:34',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3150',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2025-07-18',
    '2031-11-07',
    NULL,
    NULL,
    '2025-07-18 06:04:26',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1139',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2026-01-19',
    '2029-01-18',
    NULL,
    NULL,
    '2026-01-19 13:24:57',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 54
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0750',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2023-03-04',
    '2030-01-09',
    264640.88,
    249487.98,
    '2023-03-04 09:48:24',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 55
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3733',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-05-04',
    '2031-04-10',
    454015.11,
    221663.56,
    '2023-05-04 08:27:31',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4741',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-02-18',
    '2028-10-25',
    NULL,
    NULL,
    '2024-02-18 14:58:08',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1307',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2024-03-11',
    '2031-03-18',
    303976.39,
    8238.38,
    '2024-03-11 20:27:08',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 58
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3814',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-04-10',
    '2029-09-22',
    145247.13,
    47473.42,
    '2024-04-10 12:17:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1654',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-12-10',
    '2030-07-12',
    58722.48,
    31676.02,
    '2025-12-10 11:14:41',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 60
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6227',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2026-03-24',
    '2029-04-11',
    NULL,
    NULL,
    '2026-03-24 06:53:01',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4554',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2025-10-04',
    '2031-01-20',
    NULL,
    NULL,
    '2025-10-04 06:29:44',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7428',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2022-12-30',
    '2028-07-13',
    NULL,
    NULL,
    '2022-12-30 05:19:06',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5977',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-04-18',
    '2030-02-11',
    NULL,
    NULL,
    '2024-04-18 22:12:04',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 64
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2664',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-09-16',
    '2031-09-23',
    NULL,
    NULL,
    '2024-09-16 19:51:07',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 65
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6065',
    'CREDIT',
    'RUPAY',
    'EXPIRED',
    '2021-11-30',
    '2026-05-28',
    242770.11,
    89963.53,
    '2021-11-30 16:41:21',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5820',
    'DEBIT',
    'MASTERCARD',
    'EXPIRED',
    '2022-07-13',
    '2026-09-28',
    NULL,
    NULL,
    '2022-07-13 11:40:57',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3432',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2025-05-31',
    '2030-10-25',
    484463.18,
    130844.98,
    '2025-05-31 17:49:30',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4374',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-08-04',
    '2029-04-07',
    NULL,
    NULL,
    '2024-08-04 02:17:56',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1169',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-04-10',
    '2029-10-10',
    NULL,
    NULL,
    '2024-04-10 00:31:54',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9980',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-12-13',
    '2029-10-19',
    NULL,
    NULL,
    '2024-12-13 08:56:38',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 71
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2803',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-07-03',
    '2028-12-17',
    88525.83,
    63745.21,
    '2023-07-03 15:35:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8751',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-08-25',
    '2030-05-27',
    NULL,
    NULL,
    '2023-08-25 00:05:18',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4010',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-02-20',
    '2029-12-16',
    NULL,
    NULL,
    '2023-02-20 15:35:33',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2677',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-06-05',
    '2031-10-31',
    NULL,
    NULL,
    '2024-06-05 14:17:19',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 75
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7573',
    'DEBIT',
    'VISA',
    'BLOCKED',
    '2024-08-18',
    '2028-07-23',
    NULL,
    NULL,
    '2024-08-18 23:34:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6216',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-09-08',
    '2029-06-10',
    NULL,
    NULL,
    '2023-09-08 23:37:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4422',
    'DEBIT',
    'MASTERCARD',
    'INACTIVE',
    '2025-04-24',
    '2029-07-20',
    NULL,
    NULL,
    '2025-04-24 07:23:11',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 78
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9125',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-11-11',
    '2028-02-23',
    NULL,
    NULL,
    '2024-11-11 01:35:18',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 79
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3598',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-08-25',
    '2028-06-19',
    NULL,
    NULL,
    '2023-08-25 00:36:18',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 80
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5313',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2026-02-10',
    '2029-04-22',
    NULL,
    NULL,
    '2026-02-10 15:07:52',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0916',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2022-11-14',
    '2031-09-27',
    NULL,
    NULL,
    '2022-11-14 01:09:09',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3752',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-01-03',
    '2028-07-21',
    301132.87,
    125323.68,
    '2025-01-03 19:50:39',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0525',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-12-02',
    '2029-07-22',
    NULL,
    NULL,
    '2023-12-02 18:27:19',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5168',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2025-11-04',
    '2029-01-20',
    NULL,
    NULL,
    '2025-11-04 20:13:16',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6572',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-04-22',
    '2028-04-23',
    NULL,
    NULL,
    '2023-04-22 05:00:26',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 86
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4386',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2026-03-21',
    '2029-03-10',
    NULL,
    NULL,
    '2026-03-21 09:45:18',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1084',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-02-02',
    '2029-05-16',
    404522.61,
    252850.10,
    '2025-02-02 21:51:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3456',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2025-07-25',
    '2029-05-19',
    NULL,
    NULL,
    '2025-07-25 04:04:03',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9292',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-03-18',
    '2029-07-05',
    NULL,
    NULL,
    '2023-03-18 14:07:29',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5155',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-11-15',
    '2030-09-11',
    NULL,
    NULL,
    '2024-11-15 17:31:28',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3483',
    'DEBIT',
    'VISA',
    'CANCELLED',
    '2024-08-04',
    '2031-04-11',
    NULL,
    NULL,
    '2024-08-04 08:01:05',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8179',
    'DEBIT',
    'RUPAY',
    'EXPIRED',
    '2021-06-10',
    '2026-01-31',
    NULL,
    NULL,
    '2021-06-10 00:48:43',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 93
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6482',
    'CREDIT',
    'RUPAY',
    'ACTIVE',
    '2025-06-02',
    '2030-07-12',
    283533.73,
    125386.95,
    '2025-06-02 08:11:37',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7517',
    'DEBIT',
    'MASTERCARD',
    'INACTIVE',
    '2023-10-07',
    '2029-11-03',
    NULL,
    NULL,
    '2023-10-07 13:21:20',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2340',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-08-16',
    '2029-07-04',
    NULL,
    NULL,
    '2023-08-16 21:25:52',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4339',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-08-20',
    '2029-04-21',
    195473.20,
    189645.11,
    '2024-08-20 12:55:32',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2287',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-05-11',
    '2030-06-25',
    235961.41,
    44262.24,
    '2023-05-11 11:39:48',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4040',
    'DEBIT',
    'MASTERCARD',
    'BLOCKED',
    '2025-04-05',
    '2029-05-21',
    NULL,
    NULL,
    '2025-04-05 17:08:59',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 99
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9197',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2026-03-28',
    '2031-06-04',
    NULL,
    NULL,
    '2026-03-28 19:51:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 100
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8830',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-04-21',
    '2030-03-06',
    91944.14,
    91232.23,
    '2023-04-21 03:29:07',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 101
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4304',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2024-10-06',
    '2030-09-29',
    NULL,
    NULL,
    '2024-10-06 22:17:26',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 102
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9577',
    'CREDIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-04-24',
    '2028-09-13',
    222613.71,
    205220.49,
    '2023-04-24 16:47:56',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 103
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7019',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2024-01-28',
    '2029-10-18',
    NULL,
    NULL,
    '2024-01-28 16:17:52',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 104
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9560',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-02-09',
    '2031-02-21',
    NULL,
    NULL,
    '2023-02-09 21:31:55',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 105
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6543',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-07-15',
    '2030-12-26',
    NULL,
    NULL,
    '2024-07-15 17:24:29',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 106
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5930',
    'CREDIT',
    'VISA',
    'INACTIVE',
    '2025-01-22',
    '2031-02-05',
    222336.88,
    190323.25,
    '2025-01-22 13:02:20',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 107
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3593',
    'CREDIT',
    'RUPAY',
    'INACTIVE',
    '2024-04-06',
    '2030-01-20',
    494786.30,
    392065.53,
    '2024-04-06 20:09:31',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 108
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2266',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-02-03',
    '2029-10-01',
    441365.14,
    385837.16,
    '2023-02-03 14:06:33',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 109
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8348',
    'CREDIT',
    'VISA',
    'BLOCKED',
    '2024-02-07',
    '2031-07-24',
    486480.56,
    36402.49,
    '2024-02-07 08:21:39',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 110
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8085',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-07-23',
    '2031-09-03',
    NULL,
    NULL,
    '2024-07-23 17:24:20',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 111
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1489',
    'DEBIT',
    'MASTERCARD',
    'CANCELLED',
    '2026-03-14',
    '2031-05-09',
    NULL,
    NULL,
    '2026-03-14 02:15:40',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 112
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0771',
    'DEBIT',
    'MASTERCARD',
    'INACTIVE',
    '2025-11-22',
    '2030-04-28',
    NULL,
    NULL,
    '2025-11-22 03:48:40',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 113
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1796',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-09-20',
    '2028-01-20',
    70695.94,
    56284.11,
    '2024-09-20 09:22:23',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 114
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2504',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-03-24',
    '2031-09-18',
    NULL,
    NULL,
    '2023-03-24 05:10:11',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 115
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2621',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-01-18',
    '2030-09-06',
    NULL,
    NULL,
    '2025-01-18 18:09:14',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 116
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6916',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2026-05-07',
    '2030-07-01',
    NULL,
    NULL,
    '2026-05-07 09:43:34',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 117
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9771',
    'DEBIT',
    'MASTERCARD',
    'INACTIVE',
    '2023-02-08',
    '2029-07-26',
    NULL,
    NULL,
    '2023-02-08 20:27:44',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 118
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1040',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-03-30',
    '2030-08-07',
    NULL,
    NULL,
    '2024-03-30 03:15:24',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 119
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6304',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-09-29',
    '2028-01-05',
    NULL,
    NULL,
    '2024-09-29 21:25:17',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 120
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6252',
    'DEBIT',
    'RUPAY',
    'BLOCKED',
    '2026-02-15',
    '2031-04-16',
    NULL,
    NULL,
    '2026-02-15 23:31:53',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 121
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9763',
    'CREDIT',
    'MASTERCARD',
    'BLOCKED',
    '2025-02-09',
    '2031-04-18',
    410869.38,
    89982.26,
    '2025-02-09 06:39:16',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 122
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7668',
    'DEBIT',
    'RUPAY',
    'BLOCKED',
    '2025-08-19',
    '2031-05-31',
    NULL,
    NULL,
    '2025-08-19 03:57:40',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 123
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8669',
    'DEBIT',
    'MASTERCARD',
    'EXPIRED',
    '2022-03-22',
    '2026-11-04',
    NULL,
    NULL,
    '2022-03-22 11:46:08',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 124
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4119',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-01-27',
    '2028-11-15',
    NULL,
    NULL,
    '2024-01-27 06:08:50',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 125
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9064',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-11-14',
    '2028-10-23',
    NULL,
    NULL,
    '2024-11-14 08:58:52',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 126
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0188',
    'CREDIT',
    'MASTERCARD',
    'BLOCKED',
    '2024-07-02',
    '2028-07-14',
    260749.12,
    19634.24,
    '2024-07-02 07:55:43',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 127
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1876',
    'CREDIT',
    'MASTERCARD',
    'INACTIVE',
    '2023-04-11',
    '2029-12-10',
    90636.29,
    35762.77,
    '2023-04-11 08:34:07',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 128
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8797',
    'DEBIT',
    'RUPAY',
    'BLOCKED',
    '2024-12-06',
    '2031-03-03',
    NULL,
    NULL,
    '2024-12-06 12:52:40',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 129
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4371',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-10-04',
    '2028-01-12',
    328796.09,
    310110.32,
    '2023-10-04 10:58:39',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 130
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-5573',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-10-19',
    '2031-10-27',
    NULL,
    NULL,
    '2023-10-19 09:41:26',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 131
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1827',
    'DEBIT',
    'VISA',
    'INACTIVE',
    '2024-09-10',
    '2030-08-26',
    NULL,
    NULL,
    '2024-09-10 03:06:15',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 132
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4808',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2024-04-27',
    '2031-08-26',
    477221.35,
    332377.03,
    '2024-04-27 17:26:37',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 133
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7123',
    'CREDIT',
    'VISA',
    'CANCELLED',
    '2025-11-05',
    '2030-08-20',
    327043.50,
    307111.20,
    '2025-11-05 08:02:44',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 134
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2591',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-01-28',
    '2029-12-03',
    NULL,
    NULL,
    '2025-01-28 03:43:23',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 135
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-7433',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2024-03-02',
    '2029-06-09',
    NULL,
    NULL,
    '2024-03-02 06:07:54',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 136
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-0053',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2022-10-20',
    '2031-06-23',
    318715.68,
    6806.96,
    '2022-10-20 10:15:08',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 137
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4315',
    'CREDIT',
    'VISA',
    'ACTIVE',
    '2023-04-17',
    '2029-01-19',
    313872.39,
    255194.88,
    '2023-04-17 07:21:49',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 138
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8201',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2025-08-03',
    '2028-08-14',
    NULL,
    NULL,
    '2025-08-03 17:16:51',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 139
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2927',
    'DEBIT',
    'RUPAY',
    'CANCELLED',
    '2025-08-30',
    '2027-12-22',
    NULL,
    NULL,
    '2025-08-30 11:50:50',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 140
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8317',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2024-11-29',
    '2028-03-08',
    NULL,
    NULL,
    '2024-11-29 04:47:26',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 141
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-1743',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-11-20',
    '2029-12-02',
    NULL,
    NULL,
    '2023-11-20 16:37:06',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 142
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-4889',
    'DEBIT',
    'VISA',
    'INACTIVE',
    '2026-02-27',
    '2031-08-02',
    NULL,
    NULL,
    '2026-02-27 16:19:29',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 143
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-9977',
    'DEBIT',
    'VISA',
    'ACTIVE',
    '2023-09-19',
    '2030-02-21',
    NULL,
    NULL,
    '2023-09-19 13:43:06',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 144
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-3258',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-12-12',
    '2029-09-11',
    NULL,
    NULL,
    '2025-12-12 19:09:04',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 145
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-6126',
    'DEBIT',
    'RUPAY',
    'ACTIVE',
    '2023-04-29',
    '2031-11-19',
    NULL,
    NULL,
    '2023-04-29 10:24:38',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 146
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-2646',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2023-12-27',
    '2028-06-12',
    NULL,
    NULL,
    '2023-12-27 22:07:54',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 147
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8837',
    'DEBIT',
    'RUPAY',
    'BLOCKED',
    '2025-03-12',
    '2030-04-20',
    NULL,
    NULL,
    '2025-03-12 14:56:14',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 148
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


INSERT INTO cards (
    customer_id,
    account_id,
    card_number_masked,
    card_type,
    card_network,
    card_status,
    issue_date,
    expiry_date,
    credit_limit,
    available_credit,
    created_at,
    updated_at
)
SELECT
    a.customer_id,
    a.account_id,
    '****-****-****-8689',
    'DEBIT',
    'MASTERCARD',
    'ACTIVE',
    '2025-11-13',
    '2029-08-23',
    NULL,
    NULL,
    '2025-11-13 13:20:42',
    '2026-11-22 12:00:00'
FROM accounts a
WHERE a.account_id = (
    SELECT account_id
    FROM accounts
    ORDER BY account_id
    LIMIT 1 OFFSET 149
)
AND NOT EXISTS (
    SELECT 1
    FROM cards c
    WHERE c.account_id = a.account_id
);


COMMIT;

-- ==========================================================
-- CARD DATA GENERATION COMPLETED
-- ==========================================================
