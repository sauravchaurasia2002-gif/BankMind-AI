-- BankMind AI Loan Seed Data
-- 100 Synthetic Loan Records

USE bankmind_ai;

START TRANSACTION;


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
    NULL,
    NULL,
    'BML20261122000001',
    'PERSONAL',
    'Medical expenses',
    311277.85,
    11.79,
    12,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2026-05-27 15:04:37',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 108;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000002',
    'PERSONAL',
    'Wedding expenses',
    530087.52,
    10.21,
    24,
    24512.26,
    0.00,
    'INR',
    'APPROVED',
    '2024-07-16 04:33:01',
    '2024-08-01 04:33:01',
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 71;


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
    NULL,
    NULL,
    'BML20261122000003',
    'EDUCATION',
    'Higher education',
    395411.05,
    11.79,
    72,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2026-04-27 09:11:58',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 97;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000004',
    'CAR',
    'Purchase of new car',
    2075682.20,
    11.65,
    60,
    45806.13,
    871545.15,
    'INR',
    'ACTIVE',
    '2026-03-11 22:47:39',
    '2026-03-15 22:47:39',
    '2026-03-24 22:47:39',
    '2031-03-24 22:47:39',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 92;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'BML20261122000005',
    'PERSONAL',
    'Home renovation',
    784414.92,
    17.88,
    24,
    39115.74,
    530863.26,
    'INR',
    'ACTIVE',
    '2026-04-29 22:44:11',
    '2026-05-09 22:44:11',
    '2026-05-17 22:44:11',
    '2028-05-17 22:44:11',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 93;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000006',
    'HOME',
    'Construction of a new house',
    5561832.04,
    9.55,
    84,
    91044.96,
    1793979.33,
    'INR',
    'ACTIVE',
    '2025-12-06 17:07:44',
    '2025-12-31 17:07:44',
    '2026-01-04 17:07:44',
    '2033-01-04 17:07:44',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 97;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000007',
    'CAR',
    'Vehicle upgrade',
    2007199.81,
    9.15,
    12,
    175672.24,
    0.00,
    'INR',
    'CLOSED',
    '2025-02-13 21:58:13',
    '2025-02-23 21:58:13',
    '2025-02-25 21:58:13',
    '2026-02-25 21:58:13',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 54;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000008',
    'HOME',
    'Purchase of apartment',
    3571607.36,
    10.24,
    228,
    35608.38,
    2709927.57,
    'INR',
    'ACTIVE',
    '2026-02-03 02:55:56',
    '2026-02-09 02:55:56',
    '2026-02-13 02:55:56',
    '2045-02-13 02:55:56',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 137;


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
    NULL,
    NULL,
    'BML20261122000009',
    'EDUCATION',
    'Engineering studies',
    1994918.98,
    7.69,
    96,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2026-05-20 10:51:39',
    NULL,
    NULL,
    NULL,
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 28;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000010',
    'HOME',
    'Home renovation',
    3744039.78,
    7.69,
    204,
    32943.03,
    3165903.04,
    'INR',
    'ACTIVE',
    '2024-04-07 17:18:42',
    '2024-04-17 17:18:42',
    '2024-04-26 17:18:42',
    '2041-04-26 17:18:42',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 2;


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
    NULL,
    NULL,
    'BML20261122000011',
    'CAR',
    'Vehicle upgrade',
    1256483.55,
    10.27,
    72,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2025-05-31 18:21:02',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 45;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000012',
    'CAR',
    'Vehicle upgrade',
    1416858.34,
    8.99,
    36,
    45049.12,
    0.00,
    'INR',
    'CLOSED',
    '2025-12-26 16:56:17',
    '2026-01-21 16:56:17',
    '2026-02-05 16:56:17',
    '2029-02-05 16:56:17',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 135;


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
    NULL,
    NULL,
    'BML20261122000013',
    'EDUCATION',
    'Professional certification',
    1865287.37,
    11.39,
    60,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2025-07-20 10:28:02',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 61;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000014',
    'PERSONAL',
    'Travel expenses',
    825222.09,
    17.82,
    60,
    20874.5,
    751064.75,
    'INR',
    'ACTIVE',
    '2026-03-10 07:54:06',
    '2026-04-02 07:54:06',
    '2026-04-10 07:54:06',
    '2031-04-10 07:54:06',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 42;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000015',
    'EDUCATION',
    'Higher education',
    1864935.64,
    10.78,
    48,
    48001.23,
    1163817.38,
    'INR',
    'DEFAULTED',
    '2025-02-21 22:02:58',
    '2025-03-16 22:02:58',
    '2025-03-27 22:02:58',
    '2029-03-27 22:02:58',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 132;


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
    NULL,
    NULL,
    'BML20261122000016',
    'HOME',
    'Construction of a new house',
    1136722.69,
    9.16,
    144,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2026-11-08 09:59:29',
    NULL,
    NULL,
    NULL,
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 15;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000017',
    'PERSONAL',
    'Personal financial needs',
    117314.48,
    11.90,
    48,
    3083.58,
    0.00,
    'INR',
    'CLOSED',
    '2025-09-09 16:56:36',
    '2025-09-15 16:56:36',
    '2025-09-27 16:56:36',
    '2029-09-27 16:56:36',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 146;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000018',
    'EDUCATION',
    'Higher education',
    461778.84,
    7.48,
    84,
    7078.33,
    0.00,
    'INR',
    'CLOSED',
    '2024-11-26 21:09:15',
    '2024-12-11 21:09:15',
    '2024-12-19 21:09:15',
    '2031-12-19 21:09:15',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 13;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000019',
    'CAR',
    'Purchase of new car',
    540391.87,
    8.96,
    60,
    11207.16,
    0.00,
    'INR',
    'CLOSED',
    '2024-05-18 07:28:21',
    '2024-06-02 07:28:21',
    '2024-06-05 07:28:21',
    '2029-06-05 07:28:21',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 71;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'BML20261122000020',
    'EDUCATION',
    'Overseas education',
    1726337.10,
    7.49,
    108,
    22020.97,
    0.00,
    'INR',
    'CLOSED',
    '2026-10-23 09:10:50',
    '2026-11-18 09:10:50',
    '2026-11-22 12:34:34',
    '2035-11-22 12:34:34',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 60;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000021',
    'EDUCATION',
    'Overseas education',
    861976.56,
    7.29,
    84,
    13132.07,
    0.00,
    'INR',
    'APPROVED',
    '2026-11-17 22:21:41',
    '2026-11-22 12:34:34',
    NULL,
    NULL,
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 116;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000022',
    'BUSINESS',
    'Business expansion',
    2690021.35,
    10.33,
    48,
    68653.0,
    660987.15,
    'INR',
    'ACTIVE',
    '2026-07-25 15:29:20',
    '2026-08-19 15:29:20',
    '2026-08-28 15:29:20',
    '2030-08-28 15:29:20',
    'Fixed deposit security'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 80;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000023',
    'EDUCATION',
    'Higher education',
    1720167.79,
    7.79,
    108,
    22207.58,
    431711.62,
    'INR',
    'ACTIVE',
    '2026-06-11 05:48:38',
    '2026-06-15 05:48:38',
    '2026-06-25 05:48:38',
    '2035-06-25 05:48:38',
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 60;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000024',
    'HOME',
    'Construction of a new house',
    1258320.80,
    7.75,
    180,
    11844.27,
    548172.23,
    'INR',
    'ACTIVE',
    '2025-06-06 05:08:22',
    '2025-06-29 05:08:22',
    '2025-07-11 05:08:22',
    '2040-07-11 05:08:22',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 67;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'BML20261122000025',
    'CAR',
    'Purchase of used car',
    2343840.33,
    12.68,
    12,
    208993.71,
    597551.64,
    'INR',
    'ACTIVE',
    '2024-04-27 13:57:38',
    '2024-05-17 13:57:38',
    '2024-05-19 13:57:38',
    '2025-05-19 13:57:38',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 54;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000026',
    'CAR',
    'Vehicle upgrade',
    2234394.53,
    9.85,
    24,
    102951.35,
    0.00,
    'INR',
    'CLOSED',
    '2024-06-07 16:47:54',
    '2024-07-01 16:47:54',
    '2024-07-06 16:47:54',
    '2026-07-06 16:47:54',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 135;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000027',
    'PERSONAL',
    'Wedding expenses',
    177576.56,
    10.92,
    12,
    15687.89,
    0.00,
    'INR',
    'CLOSED',
    '2026-01-08 02:39:37',
    '2026-01-19 02:39:37',
    '2026-01-29 02:39:37',
    '2027-01-29 02:39:37',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 53;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000028',
    'CAR',
    'Purchase of new car',
    852466.75,
    12.54,
    12,
    75956.15,
    347388.87,
    'INR',
    'ACTIVE',
    '2026-05-16 13:28:58',
    '2026-05-31 13:28:58',
    '2026-06-14 13:28:58',
    '2027-06-14 13:28:58',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 0;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000029',
    'HOME',
    'Home renovation',
    4585922.74,
    8.78,
    60,
    94707.31,
    4026194.49,
    'INR',
    'ACTIVE',
    '2026-04-07 09:50:12',
    '2026-05-07 09:50:12',
    '2026-05-19 09:50:12',
    '2031-05-19 09:50:12',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 139;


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
    NULL,
    NULL,
    'BML20261122000030',
    'BUSINESS',
    'Business expansion',
    1073504.84,
    11.16,
    12,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2024-11-20 04:55:39',
    NULL,
    NULL,
    NULL,
    'Business equipment'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 63;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000031',
    'BUSINESS',
    'Business expansion',
    2328698.25,
    13.34,
    36,
    78844.95,
    0.00,
    'INR',
    'CLOSED',
    '2025-07-26 06:39:35',
    '2025-08-22 06:39:35',
    '2025-09-04 06:39:35',
    '2028-09-04 06:39:35',
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 45;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000032',
    'CAR',
    'Purchase of used car',
    1205768.97,
    11.35,
    72,
    23167.44,
    875338.40,
    'INR',
    'ACTIVE',
    '2025-07-02 02:51:44',
    '2025-07-09 02:51:44',
    '2025-07-22 02:51:44',
    '2031-07-22 02:51:44',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 97;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000033',
    'HOME',
    'Home renovation',
    3991971.03,
    8.42,
    144,
    44135.79,
    0.00,
    'INR',
    'CLOSED',
    '2025-08-23 11:42:53',
    '2025-09-15 11:42:53',
    '2025-09-19 11:42:53',
    '2037-09-19 11:42:53',
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 102;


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
    NULL,
    NULL,
    'BML20261122000034',
    'CAR',
    'Purchase of used car',
    1420692.49,
    11.40,
    84,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2025-01-13 11:34:17',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 29;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000035',
    'BUSINESS',
    'Inventory financing',
    1694598.63,
    9.76,
    84,
    27922.65,
    1678570.29,
    'INR',
    'DEFAULTED',
    '2024-12-15 01:09:20',
    '2024-12-30 01:09:20',
    '2025-01-09 01:09:20',
    '2032-01-09 01:09:20',
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 29;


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
    NULL,
    NULL,
    'BML20261122000036',
    'CAR',
    'Purchase of new car',
    1259326.53,
    10.60,
    84,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2025-10-14 23:18:55',
    NULL,
    NULL,
    NULL,
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 110;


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
    NULL,
    NULL,
    'BML20261122000037',
    'BUSINESS',
    'Purchase of equipment',
    4316068.76,
    14.04,
    60,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2024-01-19 01:18:56',
    NULL,
    NULL,
    NULL,
    'Business equipment'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 104;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000038',
    'CAR',
    'Purchase of used car',
    722048.20,
    11.32,
    48,
    18774.12,
    364314.02,
    'INR',
    'ACTIVE',
    '2025-11-30 14:09:58',
    '2025-12-20 14:09:58',
    '2025-12-25 14:09:58',
    '2029-12-25 14:09:58',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 0;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000039',
    'EDUCATION',
    'Management studies',
    1252656.98,
    8.61,
    96,
    18099.24,
    996240.04,
    'INR',
    'ACTIVE',
    '2024-05-31 04:47:44',
    '2024-06-18 04:47:44',
    '2024-06-26 04:47:44',
    '2032-06-26 04:47:44',
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 43;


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
    NULL,
    NULL,
    'BML20261122000040',
    'BUSINESS',
    'Business expansion',
    4182905.59,
    14.26,
    60,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2025-08-19 05:19:34',
    NULL,
    NULL,
    NULL,
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 37;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000041',
    'HOME',
    'Purchase of apartment',
    4973280.82,
    9.81,
    228,
    48185.35,
    4132833.91,
    'INR',
    'DEFAULTED',
    '2024-07-26 13:38:50',
    '2024-08-15 13:38:50',
    '2024-08-19 13:38:50',
    '2043-08-19 13:38:50',
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 98;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000042',
    'HOME',
    'Purchase of residential property',
    1036041.32,
    9.75,
    96,
    15584.34,
    951577.57,
    'INR',
    'ACTIVE',
    '2024-07-05 04:36:31',
    '2024-07-12 04:36:31',
    '2024-07-25 04:36:31',
    '2032-07-25 04:36:31',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 132;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000043',
    'HOME',
    'Purchase of apartment',
    1788830.89,
    7.90,
    228,
    15175.99,
    0.00,
    'INR',
    'CLOSED',
    '2023-11-30 16:13:35',
    '2023-12-21 16:13:35',
    '2023-12-27 16:13:35',
    '2042-12-27 16:13:35',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 113;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000044',
    'EDUCATION',
    'Engineering studies',
    1512945.34,
    9.37,
    60,
    31678.64,
    0.00,
    'INR',
    'CLOSED',
    '2025-07-03 13:21:35',
    '2025-07-13 13:21:35',
    '2025-07-26 13:21:35',
    '2030-07-26 13:21:35',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 133;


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
    NULL,
    NULL,
    'BML20261122000045',
    'EDUCATION',
    'Engineering studies',
    642883.49,
    8.36,
    72,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2026-06-10 07:32:18',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 38;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000046',
    'HOME',
    'Purchase of apartment',
    1417487.53,
    8.72,
    228,
    12746.37,
    730158.65,
    'INR',
    'ACTIVE',
    '2024-07-24 10:18:33',
    '2024-08-01 10:18:33',
    '2024-08-15 10:18:33',
    '2043-08-15 10:18:33',
    'Apartment property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 149;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000047',
    'PERSONAL',
    'Medical expenses',
    333682.02,
    13.12,
    48,
    8971.74,
    0.00,
    'INR',
    'CLOSED',
    '2025-08-27 18:48:01',
    '2025-09-05 18:48:01',
    '2025-09-10 18:48:01',
    '2029-09-10 18:48:01',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 111;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000048',
    'CAR',
    'Vehicle upgrade',
    2055913.11,
    11.62,
    84,
    35876.02,
    452763.13,
    'INR',
    'ACTIVE',
    '2024-04-09 07:55:46',
    '2024-04-30 07:55:46',
    '2024-05-09 07:55:46',
    '2031-05-09 07:55:46',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 100;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000049',
    'PERSONAL',
    'Home renovation',
    178914.51,
    13.69,
    12,
    16038.13,
    96797.13,
    'INR',
    'ACTIVE',
    '2025-06-07 22:46:25',
    '2025-06-19 22:46:25',
    '2025-06-23 22:46:25',
    '2026-06-23 22:46:25',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 86;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000050',
    'CAR',
    'Purchase of new car',
    1334675.04,
    11.75,
    12,
    118428.22,
    0.00,
    'INR',
    'CLOSED',
    '2024-12-06 04:24:45',
    '2024-12-28 04:24:45',
    '2024-12-30 04:24:45',
    '2025-12-30 04:24:45',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 10;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000051',
    'PERSONAL',
    'Travel expenses',
    276617.69,
    13.79,
    12,
    24809.38,
    214426.72,
    'INR',
    'ACTIVE',
    '2025-09-01 19:38:42',
    '2025-09-25 19:38:42',
    '2025-09-30 19:38:42',
    '2026-09-30 19:38:42',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 42;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000052',
    'PERSONAL',
    'Wedding expenses',
    205577.52,
    12.49,
    60,
    4624.02,
    181117.83,
    'INR',
    'ACTIVE',
    '2026-10-01 01:13:06',
    '2026-10-21 01:13:06',
    '2026-11-01 01:13:06',
    '2031-11-01 01:13:06',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 96;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000053',
    'BUSINESS',
    'Business expansion',
    3322590.78,
    9.71,
    60,
    70122.06,
    1529730.18,
    'INR',
    'ACTIVE',
    '2026-03-19 15:58:17',
    '2026-04-15 15:58:17',
    '2026-04-16 15:58:17',
    '2031-04-16 15:58:17',
    'Fixed deposit security'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 109;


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
    NULL,
    NULL,
    'BML20261122000054',
    'CAR',
    'Vehicle upgrade',
    1224129.23,
    10.45,
    48,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2024-11-10 13:26:07',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 117;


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
    NULL,
    NULL,
    'BML20261122000055',
    'EDUCATION',
    'Professional certification',
    1091318.82,
    10.25,
    120,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2024-03-06 19:39:03',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 111;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000056',
    'CAR',
    'Purchase of new car',
    2127608.24,
    8.43,
    48,
    52371.65,
    0.00,
    'INR',
    'CLOSED',
    '2025-07-10 19:39:24',
    '2025-07-30 19:39:24',
    '2025-08-09 19:39:24',
    '2029-08-09 19:39:24',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 97;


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
    NULL,
    NULL,
    'BML20261122000057',
    'CAR',
    'Vehicle upgrade',
    766663.67,
    11.99,
    36,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2025-04-28 14:52:15',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 70;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000058',
    'BUSINESS',
    'Business expansion',
    885258.33,
    14.04,
    96,
    15398.43,
    0.00,
    'INR',
    'CLOSED',
    '2025-07-17 19:14:32',
    '2025-08-08 19:14:32',
    '2025-08-20 19:14:32',
    '2033-08-20 19:14:32',
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 125;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000059',
    'CAR',
    'Purchase of used car',
    1821931.74,
    9.53,
    60,
    38290.67,
    0.00,
    'INR',
    'APPROVED',
    '2024-10-27 19:20:43',
    '2024-11-15 19:20:43',
    NULL,
    NULL,
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 135;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000060',
    'CAR',
    'Purchase of new car',
    896016.14,
    9.26,
    12,
    78466.01,
    539310.30,
    'INR',
    'ACTIVE',
    '2025-10-24 01:05:15',
    '2025-10-29 01:05:15',
    '2025-11-10 01:05:15',
    '2026-11-10 01:05:15',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 47;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000061',
    'CAR',
    'Vehicle upgrade',
    2448535.45,
    10.62,
    36,
    79722.0,
    1152429.66,
    'INR',
    'ACTIVE',
    '2026-05-01 05:30:31',
    '2026-05-12 05:30:31',
    '2026-05-16 05:30:31',
    '2029-05-16 05:30:31',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 77;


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
    NULL,
    NULL,
    'BML20261122000062',
    'CAR',
    'Vehicle upgrade',
    419957.24,
    9.46,
    24,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2024-02-21 08:50:28',
    NULL,
    NULL,
    NULL,
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 3;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000063',
    'EDUCATION',
    'Higher education',
    747341.27,
    11.83,
    60,
    16560.06,
    374067.16,
    'INR',
    'ACTIVE',
    '2024-03-19 08:25:21',
    '2024-04-16 08:25:21',
    '2024-04-18 08:25:21',
    '2029-04-18 08:25:21',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 18;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'BML20261122000064',
    'HOME',
    'Purchase of apartment',
    7169316.68,
    7.76,
    144,
    76664.13,
    0.00,
    'INR',
    'CLOSED',
    '2026-03-24 16:15:27',
    '2026-04-19 16:15:27',
    '2026-04-26 16:15:27',
    '2038-04-26 16:15:27',
    'Apartment property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 57;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000065',
    'EDUCATION',
    'Engineering studies',
    1218197.76,
    9.14,
    120,
    15524.07,
    0.00,
    'INR',
    'APPROVED',
    '2026-07-21 14:22:49',
    '2026-08-15 14:22:49',
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 25;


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
    NULL,
    NULL,
    'BML20261122000066',
    'PERSONAL',
    'Home renovation',
    215122.87,
    10.60,
    12,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2024-08-07 20:10:26',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 120;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000067',
    'HOME',
    'Purchase of residential property',
    2837669.43,
    10.08,
    84,
    47226.05,
    0.00,
    'INR',
    'APPROVED',
    '2025-08-01 02:56:39',
    '2025-08-28 02:56:39',
    NULL,
    NULL,
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 50;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000068',
    'HOME',
    'Purchase of apartment',
    6904674.39,
    9.98,
    84,
    114554.43,
    4462373.87,
    'INR',
    'ACTIVE',
    '2026-07-23 06:32:07',
    '2026-08-19 06:32:07',
    '2026-08-24 06:32:07',
    '2033-08-24 06:32:07',
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 145;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000069',
    'EDUCATION',
    'Professional certification',
    1429494.00,
    11.71,
    108,
    21472.66,
    328634.36,
    'INR',
    'ACTIVE',
    '2024-02-14 20:38:17',
    '2024-02-18 20:38:17',
    '2024-02-28 20:38:17',
    '2033-02-28 20:38:17',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 110;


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
    NULL,
    NULL,
    'BML20261122000070',
    'PERSONAL',
    'Medical expenses',
    963815.55,
    16.69,
    60,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2026-10-11 02:45:49',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 147;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 5
)
,
    'BML20261122000071',
    'EDUCATION',
    'Overseas education',
    940235.87,
    8.39,
    120,
    11602.34,
    871402.54,
    'INR',
    'ACTIVE',
    '2024-06-12 13:27:52',
    '2024-07-10 13:27:52',
    '2024-07-18 13:27:52',
    '2034-07-18 13:27:52',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 120;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000072',
    'CAR',
    'Purchase of used car',
    2187012.81,
    9.65,
    72,
    40131.3,
    1771862.07,
    'INR',
    'ACTIVE',
    '2024-02-12 02:04:57',
    '2024-03-06 02:04:57',
    '2024-03-13 02:04:57',
    '2030-03-13 02:04:57',
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 140;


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
    NULL,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000073',
    'CAR',
    'Purchase of used car',
    555027.52,
    11.86,
    84,
    9756.25,
    0.00,
    'INR',
    'APPROVED',
    '2024-01-04 12:32:04',
    '2024-01-27 12:32:04',
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 138;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000074',
    'HOME',
    'Purchase of apartment',
    5047120.17,
    9.00,
    228,
    46276.88,
    1505353.67,
    'INR',
    'ACTIVE',
    '2026-08-09 05:09:54',
    '2026-08-19 05:09:54',
    '2026-08-28 05:09:54',
    '2045-08-28 05:09:54',
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 73;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000075',
    'PERSONAL',
    'Personal financial needs',
    628428.08,
    11.91,
    24,
    29555.89,
    405206.91,
    'INR',
    'DEFAULTED',
    '2025-02-23 16:31:15',
    '2025-02-25 16:31:15',
    '2025-03-06 16:31:15',
    '2027-03-06 16:31:15',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 57;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 6
)
,
    'BML20261122000076',
    'HOME',
    'Construction of a new house',
    5657921.62,
    9.03,
    156,
    61750.73,
    3069930.87,
    'INR',
    'ACTIVE',
    '2024-07-24 19:00:32',
    '2024-08-10 19:00:32',
    '2024-08-14 19:00:32',
    '2037-08-14 19:00:32',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 37;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000077',
    'BUSINESS',
    'Inventory financing',
    1114287.55,
    9.49,
    84,
    18206.19,
    225001.34,
    'INR',
    'ACTIVE',
    '2024-12-25 18:05:24',
    '2025-01-04 18:05:24',
    '2025-01-18 18:05:24',
    '2032-01-18 18:05:24',
    'Fixed deposit security'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 76;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000078',
    'EDUCATION',
    'Professional certification',
    948440.05,
    9.42,
    72,
    17294.51,
    0.00,
    'INR',
    'CLOSED',
    '2024-10-10 19:59:52',
    '2024-10-22 19:59:52',
    '2024-11-05 19:59:52',
    '2030-11-05 19:59:52',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 48;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 7
)
,
    'BML20261122000079',
    'HOME',
    'Purchase of residential property',
    3670038.12,
    8.45,
    240,
    31733.4,
    0.00,
    'INR',
    'CLOSED',
    '2024-10-02 22:31:10',
    '2024-10-25 22:31:10',
    '2024-11-07 22:31:10',
    '2044-11-07 22:31:10',
    'Residential property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 38;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'BML20261122000080',
    'BUSINESS',
    'Business expansion',
    1993976.17,
    9.70,
    96,
    29941.32,
    1661911.93,
    'INR',
    'DEFAULTED',
    '2026-05-01 17:25:37',
    '2026-05-17 17:25:37',
    '2026-05-18 17:25:37',
    '2034-05-18 17:25:37',
    'Business equipment'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 104;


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
    NULL,
    NULL,
    'BML20261122000081',
    'CAR',
    'Purchase of used car',
    1823950.12,
    11.25,
    84,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2025-01-18 17:08:52',
    NULL,
    NULL,
    NULL,
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 97;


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
    NULL,
    NULL,
    'BML20261122000082',
    'BUSINESS',
    'Business expansion',
    807893.36,
    13.42,
    60,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2025-08-14 09:17:08',
    NULL,
    NULL,
    NULL,
    'Fixed deposit security'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 111;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000083',
    'PERSONAL',
    'Travel expenses',
    709301.10,
    17.23,
    12,
    64769.08,
    341266.62,
    'INR',
    'ACTIVE',
    '2025-01-27 10:31:59',
    '2025-02-07 10:31:59',
    '2025-02-13 10:31:59',
    '2026-02-13 10:31:59',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 37;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 2
)
,
    'BML20261122000084',
    'BUSINESS',
    'Working capital',
    1310255.99,
    10.23,
    120,
    17482.44,
    751104.82,
    'INR',
    'ACTIVE',
    '2024-09-29 14:00:48',
    '2024-10-22 14:00:48',
    '2024-10-26 14:00:48',
    '2034-10-26 14:00:48',
    'Business equipment'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 149;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000085',
    'CAR',
    'Purchase of used car',
    1767049.58,
    12.49,
    48,
    46959.45,
    938828.74,
    'INR',
    'ACTIVE',
    '2025-04-11 16:40:31',
    '2025-04-18 16:40:31',
    '2025-04-20 16:40:31',
    '2029-04-20 16:40:31',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 88;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 4
)
,
    'BML20261122000086',
    'CAR',
    'Vehicle upgrade',
    964667.68,
    13.00,
    84,
    17549.2,
    606720.04,
    'INR',
    'ACTIVE',
    '2024-03-08 08:41:35',
    '2024-03-17 08:41:35',
    '2024-03-24 08:41:35',
    '2031-03-24 08:41:35',
    'Car registration as collateral'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 147;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000087',
    'PERSONAL',
    'Travel expenses',
    675318.33,
    12.20,
    60,
    15090.42,
    607586.16,
    'INR',
    'DEFAULTED',
    '2026-08-13 14:29:52',
    '2026-09-07 14:29:52',
    '2026-09-15 14:29:52',
    '2031-09-15 14:29:52',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 73;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 0
)
,
    'BML20261122000088',
    'HOME',
    'Home renovation',
    5035792.56,
    9.53,
    108,
    69622.05,
    2173949.95,
    'INR',
    'ACTIVE',
    '2026-05-07 13:43:52',
    '2026-05-29 13:43:52',
    '2026-05-30 13:43:52',
    '2035-05-30 13:43:52',
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 112;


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
    NULL,
    NULL,
    'BML20261122000089',
    'HOME',
    'Home renovation',
    2918217.94,
    9.74,
    120,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2025-10-07 07:45:52',
    NULL,
    NULL,
    NULL,
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 138;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000090',
    'BUSINESS',
    'Working capital',
    4237126.79,
    10.80,
    96,
    66102.38,
    0.00,
    'INR',
    'CLOSED',
    '2025-03-28 00:14:38',
    '2025-04-24 00:14:38',
    '2025-04-26 00:14:38',
    '2033-04-26 00:14:38',
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 119;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 9
)
,
    'BML20261122000091',
    'EDUCATION',
    'Overseas education',
    1628716.52,
    8.83,
    84,
    26064.25,
    1095917.12,
    'INR',
    'DEFAULTED',
    '2026-10-25 02:56:51',
    '2026-11-13 02:56:51',
    '2026-11-15 02:56:51',
    '2033-11-15 02:56:51',
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 67;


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
    NULL,
    NULL,
    'BML20261122000092',
    'CAR',
    'Vehicle upgrade',
    814408.18,
    8.13,
    60,
    NULL,
    0.00,
    'INR',
    'UNDER_REVIEW',
    '2025-01-19 14:21:50',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 56;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000093',
    'EDUCATION',
    'Engineering studies',
    674161.33,
    9.04,
    36,
    21450.7,
    0.00,
    'INR',
    'CLOSED',
    '2026-08-22 11:13:17',
    '2026-09-02 11:13:17',
    '2026-09-10 11:13:17',
    '2029-09-10 11:13:17',
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 29;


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
    NULL,
    NULL,
    'BML20261122000094',
    'HOME',
    'Purchase of apartment',
    3411574.85,
    10.35,
    216,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2026-01-09 21:28:15',
    NULL,
    NULL,
    NULL,
    'House property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 25;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 1
)
,
    'BML20261122000095',
    'EDUCATION',
    'Management studies',
    631506.27,
    10.45,
    48,
    16153.45,
    0.00,
    'INR',
    'CLOSED',
    '2024-05-27 20:23:07',
    '2024-06-05 20:23:07',
    '2024-06-19 20:23:07',
    '2028-06-19 20:23:07',
    'Property guarantee'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 92;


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
    NULL,
    NULL,
    'BML20261122000096',
    'CAR',
    'Vehicle upgrade',
    906939.17,
    12.84,
    84,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2024-05-05 09:14:19',
    NULL,
    NULL,
    NULL,
    'Vehicle hypothecation'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 54;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 3
)
,
    'BML20261122000097',
    'PERSONAL',
    'Home renovation',
    281390.45,
    11.01,
    60,
    6119.51,
    173239.67,
    'INR',
    'ACTIVE',
    '2025-09-28 10:04:42',
    '2025-10-26 10:04:42',
    '2025-11-08 10:04:42',
    '2030-11-08 10:04:42',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 55;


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
    NULL,
    NULL,
    'BML20261122000098',
    'BUSINESS',
    'Business expansion',
    4362827.57,
    10.01,
    36,
    NULL,
    0.00,
    'INR',
    'PENDING',
    '2025-06-27 06:13:23',
    NULL,
    NULL,
    NULL,
    'Commercial property'
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 28;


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
    NULL,
    NULL,
    'BML20261122000099',
    'PERSONAL',
    'Wedding expenses',
    799009.96,
    14.71,
    12,
    NULL,
    0.00,
    'INR',
    'REJECTED',
    '2025-12-01 02:54:52',
    NULL,
    NULL,
    NULL,
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 13;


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
    a.account_id,
    
(
    SELECT user_id
    FROM users
    ORDER BY user_id
    LIMIT 1 OFFSET 8
)
,
    'BML20261122000100',
    'EDUCATION',
    'Management studies',
    1516764.02,
    9.38,
    72,
    27627.42,
    876506.10,
    'INR',
    'ACTIVE',
    '2024-01-05 14:57:42',
    '2024-01-10 14:57:42',
    '2024-01-18 14:57:42',
    '2030-01-18 14:57:42',
    NULL
FROM accounts a
ORDER BY a.account_id
LIMIT 1 OFFSET 11;


COMMIT;