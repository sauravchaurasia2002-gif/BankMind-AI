-- BankMind AI: Synthetic bank account data
-- Generated using Python

USE bankmind_ai;

START TRANSACTION;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '126247967103',
    'SALARY',
    'INR',
    736734.74,
    736734.74,
    'ACTIVE',
    '2026-01-10 16:50:37',
    NULL,
    '2026-01-10 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 82;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '196831611956',
    'FIXED_DEPOSIT',
    'INR',
    219419.34,
    219419.34,
    'ACTIVE',
    '2026-04-14 16:50:37',
    NULL,
    '2026-04-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 87;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '128355454532',
    'CURRENT',
    'INR',
    545396.54,
    545396.54,
    'ACTIVE',
    '2022-11-16 16:50:37',
    NULL,
    '2022-11-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 65;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '746174432554',
    'SALARY',
    'INR',
    759048.56,
    759048.56,
    'DORMANT',
    '2026-10-09 16:50:37',
    NULL,
    '2026-10-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 29;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '566854953850',
    'SALARY',
    'INR',
    957255.86,
    957255.86,
    'ACTIVE',
    '2025-08-08 16:50:37',
    NULL,
    '2025-08-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 21;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '199223237613',
    'FIXED_DEPOSIT',
    'INR',
    344611.77,
    344611.77,
    'ACTIVE',
    '2022-01-21 16:50:37',
    NULL,
    '2022-01-21 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 44;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '150711229823',
    'FIXED_DEPOSIT',
    'INR',
    379155.84,
    379155.84,
    'ACTIVE',
    '2021-08-21 16:50:37',
    NULL,
    '2021-08-21 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 34;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '781304820142',
    'SALARY',
    'INR',
    70485.59,
    70485.59,
    'ACTIVE',
    '2022-11-10 16:50:37',
    NULL,
    '2022-11-10 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 71;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '947087372942',
    'SALARY',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2022-01-05 16:50:37',
    '2022-01-13 16:50:37',
    '2022-01-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 85;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '406575307735',
    'FIXED_DEPOSIT',
    'INR',
    163491.44,
    163491.44,
    'ACTIVE',
    '2024-10-05 16:50:37',
    NULL,
    '2024-10-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 13;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '835339233454',
    'SALARY',
    'INR',
    648387.35,
    648387.35,
    'ACTIVE',
    '2022-12-23 16:50:37',
    NULL,
    '2022-12-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 46;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '287410804707',
    'CURRENT',
    'INR',
    270677.88,
    270677.88,
    'ACTIVE',
    '2024-09-05 16:50:37',
    NULL,
    '2024-09-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 78;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '712840989124',
    'CURRENT',
    'INR',
    768545.26,
    768545.26,
    'ACTIVE',
    '2022-01-30 16:50:37',
    NULL,
    '2022-01-30 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 82;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '984901132451',
    'SALARY',
    'INR',
    211771.86,
    211771.86,
    'ACTIVE',
    '2026-06-09 16:50:37',
    NULL,
    '2026-06-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 8;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '889742985454',
    'SALARY',
    'INR',
    396236.27,
    396236.27,
    'ACTIVE',
    '2024-01-04 16:50:37',
    NULL,
    '2024-01-04 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 73;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '256589576361',
    'SALARY',
    'INR',
    561806.77,
    561806.77,
    'ACTIVE',
    '2022-08-19 16:50:37',
    NULL,
    '2022-08-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 83;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '743158526982',
    'FIXED_DEPOSIT',
    'INR',
    362634.45,
    362634.45,
    'DORMANT',
    '2024-07-27 16:50:37',
    NULL,
    '2024-07-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 34;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '643354278056',
    'SAVINGS',
    'INR',
    110539.48,
    110539.48,
    'DORMANT',
    '2021-12-24 16:50:37',
    NULL,
    '2021-12-24 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 18;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '968270511233',
    'FIXED_DEPOSIT',
    'INR',
    382237.67,
    382237.67,
    'ACTIVE',
    '2024-08-25 16:50:37',
    NULL,
    '2024-08-25 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 81;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '377150435753',
    'SAVINGS',
    'INR',
    682028.66,
    682028.66,
    'ACTIVE',
    '2026-03-02 16:50:37',
    NULL,
    '2026-03-02 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 60;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '395282771728',
    'SALARY',
    'INR',
    158999.60,
    158999.60,
    'ACTIVE',
    '2024-05-15 16:50:37',
    NULL,
    '2024-05-15 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 69;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '894370590668',
    'SALARY',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2022-07-15 16:50:37',
    '2022-07-21 16:50:37',
    '2022-07-15 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 1;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '219883823727',
    'SALARY',
    'INR',
    609361.24,
    609361.24,
    'DORMANT',
    '2023-12-18 16:50:37',
    NULL,
    '2023-12-18 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 65;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '939124570476',
    'CURRENT',
    'INR',
    922511.65,
    922511.65,
    'ACTIVE',
    '2022-06-11 16:50:37',
    NULL,
    '2022-06-11 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 20;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '454759765684',
    'FIXED_DEPOSIT',
    'INR',
    363617.79,
    363617.79,
    'ACTIVE',
    '2021-08-07 16:50:37',
    NULL,
    '2021-08-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 1;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '161157982007',
    'CURRENT',
    'INR',
    79678.29,
    79678.29,
    'DORMANT',
    '2021-07-01 16:50:37',
    NULL,
    '2021-07-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 40;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '995440510689',
    'SAVINGS',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2023-10-28 16:50:37',
    '2023-11-22 16:50:37',
    '2023-10-28 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 94;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '822105942877',
    'FIXED_DEPOSIT',
    'INR',
    265791.57,
    265791.57,
    'FROZEN',
    '2025-11-18 16:50:37',
    NULL,
    '2025-11-18 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 17;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '931244947195',
    'CURRENT',
    'INR',
    995154.21,
    995154.21,
    'ACTIVE',
    '2024-07-27 16:50:37',
    NULL,
    '2024-07-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 78;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '582640166001',
    'FIXED_DEPOSIT',
    'INR',
    64961.87,
    64961.87,
    'ACTIVE',
    '2025-07-19 16:50:37',
    NULL,
    '2025-07-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 84;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '708117155426',
    'CURRENT',
    'INR',
    71922.09,
    71922.09,
    'ACTIVE',
    '2026-10-08 16:50:37',
    NULL,
    '2026-10-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 3;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '349360964064',
    'SAVINGS',
    'INR',
    331098.06,
    331098.06,
    'FROZEN',
    '2021-12-27 16:50:37',
    NULL,
    '2021-12-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 81;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '405964900141',
    'FIXED_DEPOSIT',
    'INR',
    723629.21,
    723629.21,
    'ACTIVE',
    '2026-01-25 16:50:37',
    NULL,
    '2026-01-25 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 66;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '622165852995',
    'CURRENT',
    'INR',
    407652.90,
    407652.90,
    'DORMANT',
    '2022-04-13 16:50:37',
    NULL,
    '2022-04-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 74;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '821970820395',
    'FIXED_DEPOSIT',
    'INR',
    467557.64,
    467557.64,
    'ACTIVE',
    '2024-07-03 16:50:37',
    NULL,
    '2024-07-03 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 13;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '838967038374',
    'SAVINGS',
    'INR',
    339963.30,
    339963.30,
    'ACTIVE',
    '2022-09-22 16:50:37',
    NULL,
    '2022-09-22 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 94;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '311521368324',
    'CURRENT',
    'INR',
    422459.76,
    422459.76,
    'ACTIVE',
    '2026-01-08 16:50:37',
    NULL,
    '2026-01-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 14;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '372569912085',
    'SAVINGS',
    'INR',
    856110.93,
    856110.93,
    'ACTIVE',
    '2021-12-23 16:50:37',
    NULL,
    '2021-12-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 36;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '813181846360',
    'SAVINGS',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2021-08-12 16:50:37',
    '2021-09-06 16:50:37',
    '2021-08-12 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 13;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '547390899554',
    'FIXED_DEPOSIT',
    'INR',
    401639.25,
    401639.25,
    'ACTIVE',
    '2021-12-17 16:50:37',
    NULL,
    '2021-12-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 31;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '517318938760',
    'SAVINGS',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2025-04-27 16:50:37',
    '2025-05-27 16:50:37',
    '2025-04-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 8;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '565081604082',
    'FIXED_DEPOSIT',
    'INR',
    218483.20,
    218483.20,
    'ACTIVE',
    '2025-02-22 16:50:37',
    NULL,
    '2025-02-22 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 59;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '909941412032',
    'SAVINGS',
    'INR',
    51092.19,
    51092.19,
    'ACTIVE',
    '2026-06-27 16:50:37',
    NULL,
    '2026-06-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 8;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '683482989002',
    'CURRENT',
    'INR',
    81031.35,
    81031.35,
    'ACTIVE',
    '2023-12-17 16:50:37',
    NULL,
    '2023-12-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 62;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '753129325865',
    'SAVINGS',
    'INR',
    404371.78,
    404371.78,
    'ACTIVE',
    '2025-06-28 16:50:37',
    NULL,
    '2025-06-28 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 24;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '736712646676',
    'SAVINGS',
    'INR',
    657715.79,
    657715.79,
    'ACTIVE',
    '2024-06-16 16:50:37',
    NULL,
    '2024-06-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 73;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '445842718357',
    'SALARY',
    'INR',
    314869.68,
    314869.68,
    'ACTIVE',
    '2022-10-17 16:50:37',
    NULL,
    '2022-10-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 73;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '243433808038',
    'SALARY',
    'INR',
    752112.63,
    752112.63,
    'ACTIVE',
    '2021-08-07 16:50:37',
    NULL,
    '2021-08-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 34;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '602551183219',
    'SAVINGS',
    'INR',
    506378.81,
    506378.81,
    'ACTIVE',
    '2025-08-12 16:50:37',
    NULL,
    '2025-08-12 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 10;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '486260407870',
    'SAVINGS',
    'INR',
    285702.40,
    285702.40,
    'DORMANT',
    '2024-09-26 16:50:37',
    NULL,
    '2024-09-26 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 17;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '700581361458',
    'SALARY',
    'INR',
    654322.34,
    654322.34,
    'ACTIVE',
    '2022-04-14 16:50:37',
    NULL,
    '2022-04-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 57;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '428799513174',
    'SAVINGS',
    'INR',
    265201.46,
    265201.46,
    'FROZEN',
    '2026-01-20 16:50:37',
    NULL,
    '2026-01-20 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 2;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '708779044123',
    'CURRENT',
    'INR',
    211419.03,
    211419.03,
    'ACTIVE',
    '2023-06-02 16:50:37',
    NULL,
    '2023-06-02 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 14;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '852493720587',
    'SALARY',
    'INR',
    905431.15,
    905431.15,
    'ACTIVE',
    '2025-05-26 16:50:37',
    NULL,
    '2025-05-26 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 44;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '796181120841',
    'FIXED_DEPOSIT',
    'INR',
    4542.14,
    4542.14,
    'DORMANT',
    '2026-07-24 16:50:37',
    NULL,
    '2026-07-24 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 7;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '800641535392',
    'SALARY',
    'INR',
    552128.74,
    552128.74,
    'ACTIVE',
    '2024-05-01 16:50:37',
    NULL,
    '2024-05-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 99;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '110999011248',
    'SAVINGS',
    'INR',
    691328.60,
    691328.60,
    'ACTIVE',
    '2021-11-09 16:50:37',
    NULL,
    '2021-11-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 55;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '140997998139',
    'SALARY',
    'INR',
    430356.93,
    430356.93,
    'ACTIVE',
    '2025-12-23 16:50:37',
    NULL,
    '2025-12-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 20;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '500755918055',
    'SAVINGS',
    'INR',
    682384.62,
    682384.62,
    'DORMANT',
    '2025-08-18 16:50:37',
    NULL,
    '2025-08-18 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 6;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '486988551875',
    'FIXED_DEPOSIT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2022-08-10 16:50:37',
    '2022-08-15 16:50:37',
    '2022-08-10 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 86;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '279807112340',
    'CURRENT',
    'INR',
    180181.30,
    180181.30,
    'DORMANT',
    '2026-09-02 16:50:37',
    NULL,
    '2026-09-02 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 31;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '982236590250',
    'CURRENT',
    'INR',
    701576.91,
    701576.91,
    'ACTIVE',
    '2022-05-24 16:50:37',
    NULL,
    '2022-05-24 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 43;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '142400633488',
    'FIXED_DEPOSIT',
    'INR',
    918533.45,
    918533.45,
    'ACTIVE',
    '2022-03-25 16:50:37',
    NULL,
    '2022-03-25 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 49;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '345790651066',
    'SAVINGS',
    'INR',
    328933.69,
    328933.69,
    'ACTIVE',
    '2024-07-28 16:50:37',
    NULL,
    '2024-07-28 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 45;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '950261314384',
    'SALARY',
    'INR',
    400278.71,
    400278.71,
    'ACTIVE',
    '2023-12-14 16:50:37',
    NULL,
    '2023-12-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 9;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '224672594992',
    'SALARY',
    'INR',
    39218.94,
    39218.94,
    'ACTIVE',
    '2025-04-27 16:50:37',
    NULL,
    '2025-04-27 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 69;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '479823559180',
    'SALARY',
    'INR',
    116530.14,
    116530.14,
    'ACTIVE',
    '2023-12-10 16:50:37',
    NULL,
    '2023-12-10 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 77;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '379989256365',
    'SAVINGS',
    'INR',
    520400.43,
    520400.43,
    'ACTIVE',
    '2026-10-19 16:50:37',
    NULL,
    '2026-10-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 74;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '893224011429',
    'CURRENT',
    'INR',
    948925.61,
    948925.61,
    'ACTIVE',
    '2026-06-01 16:50:37',
    NULL,
    '2026-06-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 69;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '446273815783',
    'SAVINGS',
    'INR',
    507615.38,
    507615.38,
    'ACTIVE',
    '2025-02-14 16:50:37',
    NULL,
    '2025-02-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 43;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '458236319765',
    'FIXED_DEPOSIT',
    'INR',
    128160.51,
    128160.51,
    'ACTIVE',
    '2023-09-13 16:50:37',
    NULL,
    '2023-09-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 86;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '844657758783',
    'CURRENT',
    'INR',
    406669.09,
    406669.09,
    'ACTIVE',
    '2025-02-13 16:50:37',
    NULL,
    '2025-02-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 54;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '414837745591',
    'CURRENT',
    'INR',
    607054.91,
    607054.91,
    'ACTIVE',
    '2023-07-23 16:50:37',
    NULL,
    '2023-07-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 1;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '587328413513',
    'FIXED_DEPOSIT',
    'INR',
    473713.00,
    473713.00,
    'ACTIVE',
    '2023-12-11 16:50:37',
    NULL,
    '2023-12-11 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 42;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '822283324709',
    'SAVINGS',
    'INR',
    633307.91,
    633307.91,
    'ACTIVE',
    '2023-02-01 16:50:37',
    NULL,
    '2023-02-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 95;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '998049259818',
    'CURRENT',
    'INR',
    806756.33,
    806756.33,
    'ACTIVE',
    '2025-07-19 16:50:37',
    NULL,
    '2025-07-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 43;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '147349546511',
    'CURRENT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2023-05-20 16:50:37',
    '2023-06-17 16:50:37',
    '2023-05-20 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 19;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '598529001200',
    'FIXED_DEPOSIT',
    'INR',
    195240.80,
    195240.80,
    'DORMANT',
    '2023-08-01 16:50:37',
    NULL,
    '2023-08-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 99;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '642815054262',
    'FIXED_DEPOSIT',
    'INR',
    687934.79,
    687934.79,
    'ACTIVE',
    '2023-02-17 16:50:37',
    NULL,
    '2023-02-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 90;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '949804121401',
    'SAVINGS',
    'INR',
    176710.80,
    176710.80,
    'DORMANT',
    '2025-07-31 16:50:37',
    NULL,
    '2025-07-31 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 97;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '609030752531',
    'SAVINGS',
    'INR',
    848488.01,
    848488.01,
    'ACTIVE',
    '2021-08-31 16:50:37',
    NULL,
    '2021-08-31 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 90;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '981040982753',
    'FIXED_DEPOSIT',
    'INR',
    595856.87,
    595856.87,
    'ACTIVE',
    '2023-09-04 16:50:37',
    NULL,
    '2023-09-04 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 59;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '589159949649',
    'FIXED_DEPOSIT',
    'INR',
    446467.70,
    446467.70,
    'DORMANT',
    '2023-09-26 16:50:37',
    NULL,
    '2023-09-26 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 97;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '595959950216',
    'SALARY',
    'INR',
    638023.78,
    638023.78,
    'DORMANT',
    '2022-02-05 16:50:37',
    NULL,
    '2022-02-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 21;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '674570738361',
    'FIXED_DEPOSIT',
    'INR',
    440432.72,
    440432.72,
    'ACTIVE',
    '2025-04-08 16:50:37',
    NULL,
    '2025-04-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 99;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '358925230833',
    'SALARY',
    'INR',
    540612.07,
    540612.07,
    'ACTIVE',
    '2021-10-20 16:50:37',
    NULL,
    '2021-10-20 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 92;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '354050883222',
    'FIXED_DEPOSIT',
    'INR',
    214738.92,
    214738.92,
    'ACTIVE',
    '2022-11-06 16:50:37',
    NULL,
    '2022-11-06 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 18;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '462527878842',
    'FIXED_DEPOSIT',
    'INR',
    833058.28,
    833058.28,
    'ACTIVE',
    '2025-08-25 16:50:37',
    NULL,
    '2025-08-25 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 54;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '949994808961',
    'SAVINGS',
    'INR',
    576114.66,
    576114.66,
    'DORMANT',
    '2022-07-08 16:50:37',
    NULL,
    '2022-07-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 50;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '427928307068',
    'FIXED_DEPOSIT',
    'INR',
    835892.94,
    835892.94,
    'DORMANT',
    '2021-06-18 16:50:37',
    NULL,
    '2021-06-18 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 62;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '910664407007',
    'CURRENT',
    'INR',
    436400.14,
    436400.14,
    'ACTIVE',
    '2025-04-12 16:50:37',
    NULL,
    '2025-04-12 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 69;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '471037316428',
    'FIXED_DEPOSIT',
    'INR',
    467922.76,
    467922.76,
    'ACTIVE',
    '2022-02-04 16:50:37',
    NULL,
    '2022-02-04 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 4;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '787111968895',
    'SAVINGS',
    'INR',
    564827.59,
    564827.59,
    'FROZEN',
    '2023-06-28 16:50:37',
    NULL,
    '2023-06-28 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 17;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '804735188129',
    'FIXED_DEPOSIT',
    'INR',
    182547.30,
    182547.30,
    'ACTIVE',
    '2024-03-21 16:50:37',
    NULL,
    '2024-03-21 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 4;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '458110524275',
    'CURRENT',
    'INR',
    761468.48,
    761468.48,
    'ACTIVE',
    '2024-11-30 16:50:37',
    NULL,
    '2024-11-30 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 34;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '925828823896',
    'FIXED_DEPOSIT',
    'INR',
    470836.53,
    470836.53,
    'ACTIVE',
    '2026-05-08 16:50:37',
    NULL,
    '2026-05-08 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 49;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '158151362046',
    'SALARY',
    'INR',
    781451.82,
    781451.82,
    'ACTIVE',
    '2026-06-04 16:50:37',
    NULL,
    '2026-06-04 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 96;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '929101595504',
    'SAVINGS',
    'INR',
    839389.62,
    839389.62,
    'FROZEN',
    '2025-09-09 16:50:37',
    NULL,
    '2025-09-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 84;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '362647482251',
    'CURRENT',
    'INR',
    564405.61,
    564405.61,
    'ACTIVE',
    '2026-03-02 16:50:37',
    NULL,
    '2026-03-02 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 80;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '870796451736',
    'SALARY',
    'INR',
    606286.80,
    606286.80,
    'DORMANT',
    '2025-11-13 16:50:37',
    NULL,
    '2025-11-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 28;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '227639372412',
    'CURRENT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2026-03-15 16:50:37',
    '2026-04-03 16:50:37',
    '2026-03-15 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 96;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '443291956406',
    'FIXED_DEPOSIT',
    'INR',
    199131.45,
    199131.45,
    'ACTIVE',
    '2022-10-19 16:50:37',
    NULL,
    '2022-10-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 4;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '368981957930',
    'SAVINGS',
    'INR',
    850442.95,
    850442.95,
    'ACTIVE',
    '2025-02-12 16:50:37',
    NULL,
    '2025-02-12 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 76;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '232308735151',
    'SAVINGS',
    'INR',
    661859.82,
    661859.82,
    'ACTIVE',
    '2024-05-28 16:50:37',
    NULL,
    '2024-05-28 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 77;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '810842688886',
    'SALARY',
    'INR',
    822508.59,
    822508.59,
    'ACTIVE',
    '2024-06-14 16:50:37',
    NULL,
    '2024-06-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 9;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '797340287725',
    'FIXED_DEPOSIT',
    'INR',
    176960.82,
    176960.82,
    'ACTIVE',
    '2024-05-14 16:50:37',
    NULL,
    '2024-05-14 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 14;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '817111249233',
    'SALARY',
    'INR',
    538634.73,
    538634.73,
    'ACTIVE',
    '2021-08-26 16:50:37',
    NULL,
    '2021-08-26 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 67;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '578737987515',
    'SALARY',
    'INR',
    830900.29,
    830900.29,
    'ACTIVE',
    '2025-06-07 16:50:37',
    NULL,
    '2025-06-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 62;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '368224152205',
    'FIXED_DEPOSIT',
    'INR',
    379610.31,
    379610.31,
    'ACTIVE',
    '2023-01-23 16:50:37',
    NULL,
    '2023-01-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 12;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '298964420838',
    'FIXED_DEPOSIT',
    'INR',
    259094.06,
    259094.06,
    'ACTIVE',
    '2022-05-03 16:50:37',
    NULL,
    '2022-05-03 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 4;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '756615974502',
    'SALARY',
    'INR',
    948114.52,
    948114.52,
    'ACTIVE',
    '2023-11-29 16:50:37',
    NULL,
    '2023-11-29 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 36;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '891310598800',
    'FIXED_DEPOSIT',
    'INR',
    241083.61,
    241083.61,
    'ACTIVE',
    '2022-07-23 16:50:37',
    NULL,
    '2022-07-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 11;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '884458179683',
    'FIXED_DEPOSIT',
    'INR',
    93960.30,
    93960.30,
    'ACTIVE',
    '2026-09-17 16:50:37',
    NULL,
    '2026-09-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 61;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '861946100998',
    'CURRENT',
    'INR',
    369651.43,
    369651.43,
    'ACTIVE',
    '2023-07-19 16:50:37',
    NULL,
    '2023-07-19 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 29;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '480237414389',
    'FIXED_DEPOSIT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2023-09-21 16:50:37',
    '2023-10-02 16:50:37',
    '2023-09-21 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 71;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '601234945339',
    'SALARY',
    'INR',
    121535.23,
    121535.23,
    'ACTIVE',
    '2025-07-07 16:50:37',
    NULL,
    '2025-07-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 46;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '230204286982',
    'CURRENT',
    'INR',
    484714.39,
    484714.39,
    'ACTIVE',
    '2022-09-01 16:50:37',
    NULL,
    '2022-09-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 25;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '678790685708',
    'SALARY',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2022-02-20 16:50:37',
    '2022-02-27 16:50:37',
    '2022-02-20 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 93;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '496114023998',
    'CURRENT',
    'INR',
    534600.95,
    534600.95,
    'ACTIVE',
    '2022-11-02 16:50:37',
    NULL,
    '2022-11-02 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 38;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '705824576198',
    'SALARY',
    'INR',
    638231.79,
    638231.79,
    'ACTIVE',
    '2026-02-06 16:50:37',
    NULL,
    '2026-02-06 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 36;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '213777457648',
    'SAVINGS',
    'INR',
    479235.49,
    479235.49,
    'ACTIVE',
    '2024-03-05 16:50:37',
    NULL,
    '2024-03-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 97;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '375098568281',
    'FIXED_DEPOSIT',
    'INR',
    401306.73,
    401306.73,
    'ACTIVE',
    '2026-06-11 16:50:37',
    NULL,
    '2026-06-11 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 44;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '793968021638',
    'SAVINGS',
    'INR',
    563276.76,
    563276.76,
    'ACTIVE',
    '2022-04-05 16:50:37',
    NULL,
    '2022-04-05 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 10;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '229914990914',
    'FIXED_DEPOSIT',
    'INR',
    618799.93,
    618799.93,
    'ACTIVE',
    '2022-05-17 16:50:37',
    NULL,
    '2022-05-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 39;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '518856259659',
    'FIXED_DEPOSIT',
    'INR',
    860306.50,
    860306.50,
    'FROZEN',
    '2025-02-21 16:50:37',
    NULL,
    '2025-02-21 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 100;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '724081856069',
    'SAVINGS',
    'INR',
    100134.34,
    100134.34,
    'ACTIVE',
    '2022-08-29 16:50:37',
    NULL,
    '2022-08-29 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 55;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '788087209613',
    'CURRENT',
    'INR',
    157900.04,
    157900.04,
    'ACTIVE',
    '2026-05-09 16:50:37',
    NULL,
    '2026-05-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 98;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '183975167271',
    'CURRENT',
    'INR',
    689681.76,
    689681.76,
    'ACTIVE',
    '2024-04-13 16:50:37',
    NULL,
    '2024-04-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 23;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '135610687504',
    'CURRENT',
    'INR',
    703284.57,
    703284.57,
    'ACTIVE',
    '2025-03-22 16:50:37',
    NULL,
    '2025-03-22 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 61;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '851924991536',
    'CURRENT',
    'INR',
    791456.50,
    791456.50,
    'FROZEN',
    '2022-05-23 16:50:37',
    NULL,
    '2022-05-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 59;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '983308055200',
    'CURRENT',
    'INR',
    225584.64,
    225584.64,
    'ACTIVE',
    '2023-10-03 16:50:37',
    NULL,
    '2023-10-03 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 76;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '395959373593',
    'CURRENT',
    'INR',
    792835.94,
    792835.94,
    'ACTIVE',
    '2025-11-17 16:50:37',
    NULL,
    '2025-11-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 20;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '582275910205',
    'SAVINGS',
    'INR',
    700033.95,
    700033.95,
    'ACTIVE',
    '2025-02-07 16:50:37',
    NULL,
    '2025-02-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 77;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '694854998490',
    'FIXED_DEPOSIT',
    'INR',
    40820.92,
    40820.92,
    'ACTIVE',
    '2023-06-16 16:50:37',
    NULL,
    '2023-06-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 35;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '455342117469',
    'SALARY',
    'INR',
    961949.19,
    961949.19,
    'ACTIVE',
    '2025-07-11 16:50:37',
    NULL,
    '2025-07-11 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 56;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '842018995729',
    'SALARY',
    'INR',
    756512.56,
    756512.56,
    'ACTIVE',
    '2022-07-13 16:50:37',
    NULL,
    '2022-07-13 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 74;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '815193503850',
    'FIXED_DEPOSIT',
    'INR',
    996948.53,
    996948.53,
    'FROZEN',
    '2025-10-16 16:50:37',
    NULL,
    '2025-10-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 61;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '996079577156',
    'FIXED_DEPOSIT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2024-03-04 16:50:37',
    '2024-03-16 16:50:37',
    '2024-03-04 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 56;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '453618866942',
    'SAVINGS',
    'INR',
    412233.44,
    412233.44,
    'DORMANT',
    '2024-12-16 16:50:37',
    NULL,
    '2024-12-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 53;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '827087359039',
    'FIXED_DEPOSIT',
    'INR',
    37660.43,
    37660.43,
    'DORMANT',
    '2023-09-22 16:50:37',
    NULL,
    '2023-09-22 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 64;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '376228747842',
    'SALARY',
    'INR',
    404770.88,
    404770.88,
    'ACTIVE',
    '2022-06-23 16:50:37',
    NULL,
    '2022-06-23 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 12;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '821559449515',
    'FIXED_DEPOSIT',
    'INR',
    518920.95,
    518920.95,
    'ACTIVE',
    '2025-10-03 16:50:37',
    NULL,
    '2025-10-03 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 66;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '648709745211',
    'FIXED_DEPOSIT',
    'INR',
    267789.18,
    267789.18,
    'DORMANT',
    '2025-09-01 16:50:37',
    NULL,
    '2025-09-01 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 80;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '417516936790',
    'FIXED_DEPOSIT',
    'INR',
    122304.66,
    122304.66,
    'DORMANT',
    '2024-02-03 16:50:37',
    NULL,
    '2024-02-03 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 17;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '978788412279',
    'CURRENT',
    'INR',
    551288.17,
    551288.17,
    'ACTIVE',
    '2025-01-24 16:50:37',
    NULL,
    '2025-01-24 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 81;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '200536554489',
    'CURRENT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2021-09-09 16:50:37',
    '2021-09-13 16:50:37',
    '2021-09-09 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 71;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '232916613814',
    'CURRENT',
    'INR',
    292569.70,
    292569.70,
    'ACTIVE',
    '2022-10-16 16:50:37',
    NULL,
    '2022-10-16 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 60;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '556440884355',
    'FIXED_DEPOSIT',
    'INR',
    0.00,
    0.00,
    'CLOSED',
    '2025-06-10 16:50:37',
    '2025-06-25 16:50:37',
    '2025-06-10 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 91;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '521528027521',
    'CURRENT',
    'INR',
    746546.25,
    746546.25,
    'FROZEN',
    '2023-12-17 16:50:37',
    NULL,
    '2023-12-17 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 71;


INSERT INTO accounts (
    customer_id,
    branch_id,
    account_number,
    account_type,
    currency_code,
    available_balance,
    ledger_balance,
    account_status,
    opened_at,
    closed_at,
    created_at,
    updated_at
)
SELECT
    c.customer_id,
    c.branch_id,
    '176725411465',
    'SALARY',
    'INR',
    415527.48,
    415527.48,
    'DORMANT',
    '2022-01-07 16:50:37',
    NULL,
    '2022-01-07 16:50:37',
    '2026-11-21 16:50:37'
FROM customers c
WHERE c.customer_id = 18;

COMMIT;