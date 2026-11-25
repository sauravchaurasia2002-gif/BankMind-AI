-- BankMind AI Beneficiary Seed Data
-- 200 Synthetic Beneficiary Records
-- 100 Internal and 100 External Beneficiaries

USE bankmind_ai;

START TRANSACTION;


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Vikram Sharma',
    'Office 054',
    'EXTERNAL',
    '9000000000000054',
    'Axis Bank',
    'ICIC0721441',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 79
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 79
)

    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    'Arjun Shah',
    'Savings 079',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 79
)

    ORDER BY account_id
    LIMIT 1 OFFSET 53
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 50
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 50
)

    ORDER BY account_id
    LIMIT 1 OFFSET 50
)
,
    'Arjun Das',
    'Friend 050',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 50
)

    ORDER BY account_id
    LIMIT 1 OFFSET 50
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 92
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 92
)

    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    'Karan Nair',
    'Friend 092',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 92
)

    ORDER BY account_id
    LIMIT 1 OFFSET 44
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Varun Sharma',
    'Office 049',
    'EXTERNAL',
    '9000000000000049',
    'Bank of Baroda',
    'HDFC0526218',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 66
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 66
)

    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    'Varun Nair',
    'Personal 066',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 66
)

    ORDER BY account_id
    LIMIT 1 OFFSET 62
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Gupta',
    'Family 003',
    'EXTERNAL',
    '9000000000000003',
    'IndusInd Bank',
    'UTIB0423697',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 55
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 55
)

    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    'Rohan Kumar',
    'Friend 055',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 55
)

    ORDER BY account_id
    LIMIT 1 OFFSET 85
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Varun Das',
    'Savings 064',
    'EXTERNAL',
    '9000000000000064',
    'Canara Bank',
    'KKBK0331294',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Varun Patel',
    'Family 018',
    'EXTERNAL',
    '9000000000000018',
    'HDFC Bank',
    'UTIB0985996',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Anjali Rao',
    'Business 066',
    'EXTERNAL',
    '9000000000000066',
    'ICICI Bank',
    'UBIN0037967',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Das',
    'Office 029',
    'EXTERNAL',
    '9000000000000029',
    'Axis Bank',
    'HDFC0406846',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aditya Kumar',
    'Personal 030',
    'EXTERNAL',
    '9000000000000030',
    'ICICI Bank',
    'UTIB0557108',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rohan Patel',
    'Personal 010',
    'EXTERNAL',
    '9000000000000010',
    'Punjab National Bank',
    'PUNB0211157',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 52
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 52
)

    ORDER BY account_id
    LIMIT 1 OFFSET 64
)
,
    'Vikram Reddy',
    'Business 052',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 52
)

    ORDER BY account_id
    LIMIT 1 OFFSET 64
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Divya Patel',
    'Personal 028',
    'EXTERNAL',
    '9000000000000028',
    'HDFC Bank',
    'BARB0883377',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Priya Mehta',
    'Personal 098',
    'EXTERNAL',
    '9000000000000098',
    'ICICI Bank',
    'UTIB0091031',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)

    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    'Rohan Malhotra',
    'Savings 021',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 21
)

    ORDER BY account_id
    LIMIT 1 OFFSET 47
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Neha Joshi',
    'Family 095',
    'EXTERNAL',
    '9000000000000095',
    'ICICI Bank',
    'BARB0851819',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)

    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    'Kavita Rao',
    'Office 006',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 6
)

    ORDER BY account_id
    LIMIT 1 OFFSET 42
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)

    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
,
    'Rohan Malhotra',
    'Savings 028',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 28
)

    ORDER BY account_id
    LIMIT 1 OFFSET 96
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Joshi',
    'Personal 046',
    'EXTERNAL',
    '9000000000000046',
    'IndusInd Bank',
    'KKBK0254716',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 83
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 83
)

    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
,
    'Aditya Singh',
    'Family 083',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 83
)

    ORDER BY account_id
    LIMIT 1 OFFSET 81
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 60
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 60
)

    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
,
    'Pooja Joshi',
    'Business 060',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 60
)

    ORDER BY account_id
    LIMIT 1 OFFSET 20
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 80
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 80
)

    ORDER BY account_id
    LIMIT 1 OFFSET 60
)
,
    'Pooja Das',
    'Personal 080',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 80
)

    ORDER BY account_id
    LIMIT 1 OFFSET 60
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)

    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    'Aditya Sharma',
    'Friend 002',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 2
)

    ORDER BY account_id
    LIMIT 1 OFFSET 14
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 90
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 90
)

    ORDER BY account_id
    LIMIT 1 OFFSET 30
)
,
    'Deepak Rao',
    'Business 090',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 90
)

    ORDER BY account_id
    LIMIT 1 OFFSET 30
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Karan Verma',
    'Savings 078',
    'EXTERNAL',
    '9000000000000078',
    'Punjab National Bank',
    'PUNB0471447',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 68
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 68
)

    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
,
    'Pooja Patel',
    'Friend 068',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 68
)

    ORDER BY account_id
    LIMIT 1 OFFSET 76
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 75
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 75
)

    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    'Akash Das',
    'Office 075',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 75
)

    ORDER BY account_id
    LIMIT 1 OFFSET 25
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)

    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
,
    'Varun Joshi',
    'Savings 016',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 16
)

    ORDER BY account_id
    LIMIT 1 OFFSET 12
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)

    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    'Ananya Singh',
    'Family 005',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 5
)

    ORDER BY account_id
    LIMIT 1 OFFSET 35
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 76
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 76
)

    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    'Isha Joshi',
    'Personal 076',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 76
)

    ORDER BY account_id
    LIMIT 1 OFFSET 32
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rahul Reddy',
    'Office 053',
    'EXTERNAL',
    '9000000000000053',
    'Axis Bank',
    'KKBK0142646',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 53
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 53
)

    ORDER BY account_id
    LIMIT 1 OFFSET 71
)
,
    'Ananya Nair',
    'Family 053',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 53
)

    ORDER BY account_id
    LIMIT 1 OFFSET 71
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)

    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
,
    'Amit Nair',
    'Office 026',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 26
)

    ORDER BY account_id
    LIMIT 1 OFFSET 82
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)

    ORDER BY account_id
    LIMIT 1 OFFSET 36
)
,
    'Deepak Shah',
    'Business 048',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 48
)

    ORDER BY account_id
    LIMIT 1 OFFSET 36
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Anjali Singh',
    'Family 015',
    'EXTERNAL',
    '9000000000000015',
    'ICICI Bank',
    'SBIN0464022',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Kumar',
    'Savings 032',
    'EXTERNAL',
    '9000000000000032',
    'Punjab National Bank',
    'UBIN0813425',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Akash Shah',
    'Friend 092',
    'EXTERNAL',
    '9000000000000092',
    'Axis Bank',
    'INDB0304864',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)

    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
,
    'Vikram Nair',
    'Friend 008',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 8
)

    ORDER BY account_id
    LIMIT 1 OFFSET 56
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Varun Mishra',
    'Business 011',
    'EXTERNAL',
    '9000000000000011',
    'Kotak Mahindra Bank',
    'INDB0211210',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Isha Mishra',
    'Savings 089',
    'EXTERNAL',
    '9000000000000089',
    'Canara Bank',
    'PUNB0461443',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)

    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    'Amit Singh',
    'Business 039',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 39
)

    ORDER BY account_id
    LIMIT 1 OFFSET 73
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 87
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 87
)

    ORDER BY account_id
    LIMIT 1 OFFSET 9
)
,
    'Amit Mishra',
    'Personal 087',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 87
)

    ORDER BY account_id
    LIMIT 1 OFFSET 9
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)

    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    'Aditya Rao',
    'Savings 018',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 18
)

    ORDER BY account_id
    LIMIT 1 OFFSET 26
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Akash Verma',
    'Savings 048',
    'EXTERNAL',
    '9000000000000048',
    'Bank of Baroda',
    'ICIC0555313',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Nikhil Gupta',
    'Family 001',
    'EXTERNAL',
    '9000000000000001',
    'Punjab National Bank',
    'CNRB0343829',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Isha Shah',
    'Office 062',
    'EXTERNAL',
    '9000000000000062',
    'IndusInd Bank',
    'SBIN0760062',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 56
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 56
)

    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    'Amit Mehta',
    'Office 056',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 56
)

    ORDER BY account_id
    LIMIT 1 OFFSET 92
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 71
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 71
)

    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    'Amit Nair',
    'Business 071',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 71
)

    ORDER BY account_id
    LIMIT 1 OFFSET 97
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Isha Sharma',
    'Office 033',
    'EXTERNAL',
    '9000000000000033',
    'State Bank of India',
    'INDB0879978',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 98
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 98
)

    ORDER BY account_id
    LIMIT 1 OFFSET 86
)
,
    'Neha Mehta',
    'Personal 098',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 98
)

    ORDER BY account_id
    LIMIT 1 OFFSET 86
)
,
    NULL,
    NULL,
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Gupta',
    'Savings 031',
    'EXTERNAL',
    '9000000000000031',
    'Punjab National Bank',
    'UBIN0208961',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Pooja Patel',
    'Office 052',
    'EXTERNAL',
    '9000000000000052',
    'Bank of Baroda',
    'INDB0581700',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aakash Reddy',
    'Savings 099',
    'EXTERNAL',
    '9000000000000099',
    'State Bank of India',
    'ICIC0559439',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)

    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    'Nikhil Reddy',
    'Personal 019',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 19
)

    ORDER BY account_id
    LIMIT 1 OFFSET 33
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)

    ORDER BY account_id
    LIMIT 1 OFFSET 3
)
,
    'Anjali Kumar',
    'Business 029',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 29
)

    ORDER BY account_id
    LIMIT 1 OFFSET 3
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)

    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    'Rohan Verma',
    'Business 007',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 7
)

    ORDER BY account_id
    LIMIT 1 OFFSET 49
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Karan Joshi',
    'Savings 100',
    'EXTERNAL',
    '9000000000000100',
    'Punjab National Bank',
    'INDB0492299',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)

    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
,
    'Meera Das',
    'Personal 003',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 3
)

    ORDER BY account_id
    LIMIT 1 OFFSET 21
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Divya Singh',
    'Office 087',
    'EXTERNAL',
    '9000000000000087',
    'ICICI Bank',
    'PUNB0606551',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Pooja Sharma',
    'Savings 035',
    'EXTERNAL',
    '9000000000000035',
    'ICICI Bank',
    'HDFC0934278',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)

    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    'Aditya Sharma',
    'Business 046',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 46
)

    ORDER BY account_id
    LIMIT 1 OFFSET 22
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Shah',
    'Family 086',
    'EXTERNAL',
    '9000000000000086',
    'HDFC Bank',
    'KKBK0113739',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 95
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 95
)

    ORDER BY account_id
    LIMIT 1 OFFSET 65
)
,
    'Aakash Reddy',
    'Business 095',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 95
)

    ORDER BY account_id
    LIMIT 1 OFFSET 65
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Vikram Joshi',
    'Friend 024',
    'EXTERNAL',
    '9000000000000024',
    'HDFC Bank',
    'PUNB0783720',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sanjay Malhotra',
    'Personal 055',
    'EXTERNAL',
    '9000000000000055',
    'State Bank of India',
    'CNRB0098557',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Arjun Patel',
    'Office 008',
    'EXTERNAL',
    '9000000000000008',
    'IndusInd Bank',
    'PUNB0551245',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Priya Patel',
    'Family 059',
    'EXTERNAL',
    '9000000000000059',
    'Union Bank of India',
    'UBIN0675304',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)

    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    'Rohan Malhotra',
    'Friend 030',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 30
)

    ORDER BY account_id
    LIMIT 1 OFFSET 10
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)

    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    'Aditya Reddy',
    'Savings 049',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 49
)

    ORDER BY account_id
    LIMIT 1 OFFSET 43
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)

    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    'Aarav Verma',
    'Family 033',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 33
)

    ORDER BY account_id
    LIMIT 1 OFFSET 31
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)

    ORDER BY account_id
    LIMIT 1 OFFSET 0
)
,
    'Priya Verma',
    'Office 000',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 0
)

    ORDER BY account_id
    LIMIT 1 OFFSET 0
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Meera Patel',
    'Office 090',
    'EXTERNAL',
    '9000000000000090',
    'Canara Bank',
    'ICIC0751214',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 99
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 99
)

    ORDER BY account_id
    LIMIT 1 OFFSET 93
)
,
    'Rohan Sharma',
    'Business 099',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 99
)

    ORDER BY account_id
    LIMIT 1 OFFSET 93
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Das',
    'Office 063',
    'EXTERNAL',
    '9000000000000063',
    'Punjab National Bank',
    'CNRB0170563',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aditya Joshi',
    'Friend 012',
    'EXTERNAL',
    '9000000000000012',
    'Union Bank of India',
    'HDFC0854410',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 96
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 96
)

    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
,
    'Kavita Kumar',
    'Personal 096',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 96
)

    ORDER BY account_id
    LIMIT 1 OFFSET 72
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rahul Joshi',
    'Personal 061',
    'EXTERNAL',
    '9000000000000061',
    'HDFC Bank',
    'BARB0906079',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 85
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 85
)

    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    'Deepak Gupta',
    'Family 085',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 85
)

    ORDER BY account_id
    LIMIT 1 OFFSET 95
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)

    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    'Divya Mehta',
    'Family 011',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 11
)

    ORDER BY account_id
    LIMIT 1 OFFSET 77
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)

    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
,
    'Rohan Verma',
    'Business 041',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 41
)

    ORDER BY account_id
    LIMIT 1 OFFSET 87
)
,
    NULL,
    NULL,
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rahul Das',
    'Friend 075',
    'EXTERNAL',
    '9000000000000075',
    'HDFC Bank',
    'UBIN0027833',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Kavita Verma',
    'Business 073',
    'EXTERNAL',
    '9000000000000073',
    'Kotak Mahindra Bank',
    'KKBK0080337',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Riya Gupta',
    'Friend 069',
    'EXTERNAL',
    '9000000000000069',
    'Union Bank of India',
    'BARB0943330',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Varun Rao',
    'Family 097',
    'EXTERNAL',
    '9000000000000097',
    'IndusInd Bank',
    'UBIN0269520',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 78
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 78
)

    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    'Anjali Reddy',
    'Personal 078',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 78
)

    ORDER BY account_id
    LIMIT 1 OFFSET 46
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aditya Kumar',
    'Family 039',
    'EXTERNAL',
    '9000000000000039',
    'Axis Bank',
    'KKBK0146794',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Reddy',
    'Savings 034',
    'EXTERNAL',
    '9000000000000034',
    'Axis Bank',
    'INDB0277610',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 86
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 86
)

    ORDER BY account_id
    LIMIT 1 OFFSET 2
)
,
    'Deepak Gupta',
    'Personal 086',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 86
)

    ORDER BY account_id
    LIMIT 1 OFFSET 2
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aarav Sharma',
    'Personal 045',
    'EXTERNAL',
    '9000000000000045',
    'Canara Bank',
    'HDFC0490060',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Meera Verma',
    'Office 083',
    'EXTERNAL',
    '9000000000000083',
    'Punjab National Bank',
    'ICIC0796751',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)

    ORDER BY account_id
    LIMIT 1 OFFSET 1
)
,
    'Neha Nair',
    'Personal 043',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 43
)

    ORDER BY account_id
    LIMIT 1 OFFSET 1
)
,
    NULL,
    NULL,
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 94
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 94
)

    ORDER BY account_id
    LIMIT 1 OFFSET 58
)
,
    'Rohan Mishra',
    'Friend 094',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 94
)

    ORDER BY account_id
    LIMIT 1 OFFSET 58
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Das',
    'Friend 025',
    'EXTERNAL',
    '9000000000000025',
    'Union Bank of India',
    'KKBK0437398',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)

    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    'Aakash Gupta',
    'Family 023',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 23
)

    ORDER BY account_id
    LIMIT 1 OFFSET 61
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 91
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 91
)

    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
,
    'Divya Mishra',
    'Office 091',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 91
)

    ORDER BY account_id
    LIMIT 1 OFFSET 37
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)

    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    'Deepak Verma',
    'Business 032',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 32
)

    ORDER BY account_id
    LIMIT 1 OFFSET 24
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Nair',
    'Savings 016',
    'EXTERNAL',
    '9000000000000016',
    'IndusInd Bank',
    'UTIB0456980',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Vikram Mehta',
    'Office 017',
    'EXTERNAL',
    '9000000000000017',
    'Union Bank of India',
    'HDFC0434254',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 93
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 93
)

    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    'Meera Gupta',
    'Family 093',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 93
)

    ORDER BY account_id
    LIMIT 1 OFFSET 51
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Nikhil Kumar',
    'Family 079',
    'EXTERNAL',
    '9000000000000079',
    'HDFC Bank',
    'CNRB0386916',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Amit Rao',
    'Personal 020',
    'EXTERNAL',
    '9000000000000020',
    'Union Bank of India',
    'PUNB0647002',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)

    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    'Akash Singh',
    'Savings 014',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 14
)

    ORDER BY account_id
    LIMIT 1 OFFSET 98
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Amit Reddy',
    'Office 004',
    'EXTERNAL',
    '9000000000000004',
    'IndusInd Bank',
    'CNRB0370661',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)

    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    'Riya Reddy',
    'Office 024',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 24
)

    ORDER BY account_id
    LIMIT 1 OFFSET 68
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)

    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
,
    'Aditya Rao',
    'Business 034',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 34
)

    ORDER BY account_id
    LIMIT 1 OFFSET 38
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aarav Kumar',
    'Friend 071',
    'EXTERNAL',
    '9000000000000071',
    'Kotak Mahindra Bank',
    'INDB0512304',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 64
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 64
)

    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
,
    'Kavita Malhotra',
    'Personal 064',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 64
)

    ORDER BY account_id
    LIMIT 1 OFFSET 48
)
,
    NULL,
    NULL,
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Priya Mehta',
    'Family 009',
    'EXTERNAL',
    '9000000000000009',
    'HDFC Bank',
    'PUNB0263545',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)

    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    'Neha Patel',
    'Business 017',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 17
)

    ORDER BY account_id
    LIMIT 1 OFFSET 19
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 63
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 63
)

    ORDER BY account_id
    LIMIT 1 OFFSET 41
)
,
    'Aditya Nair',
    'Savings 063',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 63
)

    ORDER BY account_id
    LIMIT 1 OFFSET 41
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 67
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 67
)

    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    'Meera Verma',
    'Family 067',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 67
)

    ORDER BY account_id
    LIMIT 1 OFFSET 69
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rohan Mishra',
    'Savings 076',
    'EXTERNAL',
    '9000000000000076',
    'Axis Bank',
    'PUNB0378313',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Gupta',
    'Family 042',
    'EXTERNAL',
    '9000000000000042',
    'Kotak Mahindra Bank',
    'UTIB0582775',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 58
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 58
)

    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    'Divya Nair',
    'Savings 058',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 58
)

    ORDER BY account_id
    LIMIT 1 OFFSET 6
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)

    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
,
    'Rahul Malhotra',
    'Family 036',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 36
)

    ORDER BY account_id
    LIMIT 1 OFFSET 52
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)

    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    'Aakash Rao',
    'Personal 042',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 42
)

    ORDER BY account_id
    LIMIT 1 OFFSET 94
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aakash Malhotra',
    'Business 019',
    'EXTERNAL',
    '9000000000000019',
    'Union Bank of India',
    'PUNB0156403',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Patel',
    'Family 057',
    'EXTERNAL',
    '9000000000000057',
    'Kotak Mahindra Bank',
    'HDFC0517396',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 77
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 77
)

    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    'Isha Joshi',
    'Personal 077',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 77
)

    ORDER BY account_id
    LIMIT 1 OFFSET 39
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 72
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 72
)

    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    'Vikram Shah',
    'Office 072',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 72
)

    ORDER BY account_id
    LIMIT 1 OFFSET 4
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)

    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    'Priya Verma',
    'Savings 038',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 38
)

    ORDER BY account_id
    LIMIT 1 OFFSET 66
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Divya Reddy',
    'Personal 050',
    'EXTERNAL',
    '9000000000000050',
    'Kotak Mahindra Bank',
    'INDB0660982',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)

    ORDER BY account_id
    LIMIT 1 OFFSET 28
)
,
    'Divya Malhotra',
    'Friend 004',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 4
)

    ORDER BY account_id
    LIMIT 1 OFFSET 28
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Akash Shah',
    'Business 013',
    'EXTERNAL',
    '9000000000000013',
    'State Bank of India',
    'ICIC0153917',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Arjun Reddy',
    'Personal 082',
    'EXTERNAL',
    '9000000000000082',
    'Axis Bank',
    'HDFC0101798',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)

    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
,
    'Riya Verma',
    'Business 047',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 47
)

    ORDER BY account_id
    LIMIT 1 OFFSET 29
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Joshi',
    'Family 027',
    'EXTERNAL',
    '9000000000000027',
    'Union Bank of India',
    'HDFC0547461',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Nikhil Gupta',
    'Office 093',
    'EXTERNAL',
    '9000000000000093',
    'Canara Bank',
    'BARB0005323',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Isha Verma',
    'Family 060',
    'EXTERNAL',
    '9000000000000060',
    'IndusInd Bank',
    'INDB0545784',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)

    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    'Isha Singh',
    'Savings 045',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 45
)

    ORDER BY account_id
    LIMIT 1 OFFSET 15
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Kumar',
    'Friend 007',
    'EXTERNAL',
    '9000000000000007',
    'HDFC Bank',
    'PUNB0824630',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)

    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    'Divya Nair',
    'Personal 044',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 44
)

    ORDER BY account_id
    LIMIT 1 OFFSET 8
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)

    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    'Deepak Malhotra',
    'Friend 009',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 9
)

    ORDER BY account_id
    LIMIT 1 OFFSET 63
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rohan Patel',
    'Personal 037',
    'EXTERNAL',
    '9000000000000037',
    'State Bank of India',
    'PUNB0546658',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Verma',
    'Family 065',
    'EXTERNAL',
    '9000000000000065',
    'Kotak Mahindra Bank',
    'KKBK0880371',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)

    ORDER BY account_id
    LIMIT 1 OFFSET 54
)
,
    'Nikhil Gupta',
    'Savings 022',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 22
)

    ORDER BY account_id
    LIMIT 1 OFFSET 54
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)

    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    'Rahul Shah',
    'Friend 015',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 15
)

    ORDER BY account_id
    LIMIT 1 OFFSET 5
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Gupta',
    'Friend 043',
    'EXTERNAL',
    '9000000000000043',
    'HDFC Bank',
    'SBIN0137502',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 82
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 82
)

    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
,
    'Aakash Singh',
    'Friend 082',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 82
)

    ORDER BY account_id
    LIMIT 1 OFFSET 74
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Akash Singh',
    'Office 080',
    'EXTERNAL',
    '9000000000000080',
    'Bank of Baroda',
    'CNRB0901434',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Rahul Reddy',
    'Savings 072',
    'EXTERNAL',
    '9000000000000072',
    'Kotak Mahindra Bank',
    'INDB0214624',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Sneha Sharma',
    'Family 088',
    'EXTERNAL',
    '9000000000000088',
    'IndusInd Bank',
    'PUNB0674646',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Nair',
    'Savings 022',
    'EXTERNAL',
    '9000000000000022',
    'Union Bank of India',
    'HDFC0067730',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Vikram Malhotra',
    'Business 005',
    'EXTERNAL',
    '9000000000000005',
    'State Bank of India',
    'BARB0560604',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)

    ORDER BY account_id
    LIMIT 1 OFFSET 80
)
,
    'Anjali Kumar',
    'Family 040',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 40
)

    ORDER BY account_id
    LIMIT 1 OFFSET 80
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Priya Patel',
    'Office 041',
    'EXTERNAL',
    '9000000000000041',
    'Axis Bank',
    'HDFC0980269',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)

    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
,
    'Varun Verma',
    'Business 001',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 1
)

    ORDER BY account_id
    LIMIT 1 OFFSET 7
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Kumar',
    'Friend 067',
    'EXTERNAL',
    '9000000000000067',
    'Bank of Baroda',
    'INDB0942359',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Neha Sharma',
    'Business 056',
    'EXTERNAL',
    '9000000000000056',
    'Union Bank of India',
    'BARB0082553',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Neha Rao',
    'Family 021',
    'EXTERNAL',
    '9000000000000021',
    'Kotak Mahindra Bank',
    'UBIN0413767',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 84
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 84
)

    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
,
    'Priya Reddy',
    'Savings 084',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 84
)

    ORDER BY account_id
    LIMIT 1 OFFSET 88
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Kavita Das',
    'Friend 006',
    'EXTERNAL',
    '9000000000000006',
    'Canara Bank',
    'ICIC0792854',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)

    ORDER BY account_id
    LIMIT 1 OFFSET 75
)
,
    'Aakash Nair',
    'Family 025',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 25
)

    ORDER BY account_id
    LIMIT 1 OFFSET 75
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)

    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    'Aakash Malhotra',
    'Family 013',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 13
)

    ORDER BY account_id
    LIMIT 1 OFFSET 91
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 59
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 59
)

    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    'Aditya Sharma',
    'Friend 059',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 59
)

    ORDER BY account_id
    LIMIT 1 OFFSET 13
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 57
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 57
)

    ORDER BY account_id
    LIMIT 1 OFFSET 99
)
,
    'Meera Patel',
    'Savings 057',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 57
)

    ORDER BY account_id
    LIMIT 1 OFFSET 99
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Divya Rao',
    'Personal 036',
    'EXTERNAL',
    '9000000000000036',
    'Punjab National Bank',
    'BARB0840726',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)

    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
,
    'Deepak Gupta',
    'Office 012',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 12
)

    ORDER BY account_id
    LIMIT 1 OFFSET 84
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 62
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 62
)

    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    'Ananya Shah',
    'Office 062',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 62
)

    ORDER BY account_id
    LIMIT 1 OFFSET 34
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 61
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 61
)

    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    'Meera Nair',
    'Family 061',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 61
)

    ORDER BY account_id
    LIMIT 1 OFFSET 27
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aakash Kumar',
    'Family 051',
    'EXTERNAL',
    '9000000000000051',
    'ICICI Bank',
    'ICIC0541607',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Kumar',
    'Business 058',
    'EXTERNAL',
    '9000000000000058',
    'ICICI Bank',
    'HDFC0174774',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)

    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    'Sneha Verma',
    'Personal 027',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 27
)

    ORDER BY account_id
    LIMIT 1 OFFSET 89
)
,
    NULL,
    NULL,
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)

    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    'Rahul Singh',
    'Savings 035',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 35
)

    ORDER BY account_id
    LIMIT 1 OFFSET 45
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Amit Rao',
    'Office 070',
    'EXTERNAL',
    '9000000000000070',
    'ICICI Bank',
    'ICIC0094874',
    'SAVINGS',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Divya Rao',
    'Business 094',
    'EXTERNAL',
    '9000000000000094',
    'HDFC Bank',
    'ICIC0937397',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 69
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 69
)

    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
,
    'Arjun Shah',
    'Family 069',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 69
)

    ORDER BY account_id
    LIMIT 1 OFFSET 83
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Mishra',
    'Business 038',
    'EXTERNAL',
    '9000000000000038',
    'Bank of Baroda',
    'INDB0208934',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 51
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 51
)

    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    'Sanjay Das',
    'Office 051',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 51
)

    ORDER BY account_id
    LIMIT 1 OFFSET 57
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 54
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 54
)

    ORDER BY account_id
    LIMIT 1 OFFSET 78
)
,
    'Anjali Mishra',
    'Office 054',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 54
)

    ORDER BY account_id
    LIMIT 1 OFFSET 78
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Vikram Mehta',
    'Office 096',
    'EXTERNAL',
    '9000000000000096',
    'Kotak Mahindra Bank',
    'KKBK0572836',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 65
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 65
)

    ORDER BY account_id
    LIMIT 1 OFFSET 55
)
,
    'Deepak Rao',
    'Friend 065',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 65
)

    ORDER BY account_id
    LIMIT 1 OFFSET 55
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Ananya Rao',
    'Savings 068',
    'EXTERNAL',
    '9000000000000068',
    'Union Bank of India',
    'BARB0518827',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Neha Mishra',
    'Business 014',
    'EXTERNAL',
    '9000000000000014',
    'Canara Bank',
    'PUNB0509076',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Malhotra',
    'Office 084',
    'EXTERNAL',
    '9000000000000084',
    'Kotak Mahindra Bank',
    'INDB0385603',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)

    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
,
    'Rohan Rao',
    'Savings 020',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 20
)

    ORDER BY account_id
    LIMIT 1 OFFSET 40
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Isha Shah',
    'Friend 091',
    'EXTERNAL',
    '9000000000000091',
    'ICICI Bank',
    'BARB0971194',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)

    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    'Pooja Das',
    'Office 010',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 10
)

    ORDER BY account_id
    LIMIT 1 OFFSET 70
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 74
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 74
)

    ORDER BY account_id
    LIMIT 1 OFFSET 18
)
,
    'Meera Shah',
    'Business 074',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 74
)

    ORDER BY account_id
    LIMIT 1 OFFSET 18
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)

    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    'Kavita Shah',
    'Savings 037',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 37
)

    ORDER BY account_id
    LIMIT 1 OFFSET 59
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 88
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 88
)

    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
,
    'Pooja Reddy',
    'Business 088',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 88
)

    ORDER BY account_id
    LIMIT 1 OFFSET 16
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Akash Mishra',
    'Business 002',
    'EXTERNAL',
    '9000000000000002',
    'State Bank of India',
    'BARB0209002',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 97
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 97
)

    ORDER BY account_id
    LIMIT 1 OFFSET 79
)
,
    'Divya Shah',
    'Personal 097',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 97
)

    ORDER BY account_id
    LIMIT 1 OFFSET 79
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Priya Verma',
    'Personal 040',
    'EXTERNAL',
    '9000000000000040',
    'Punjab National Bank',
    'SBIN0624239',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Kavita Singh',
    'Savings 074',
    'EXTERNAL',
    '9000000000000074',
    'HDFC Bank',
    'INDB0730581',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Shah',
    'Personal 047',
    'EXTERNAL',
    '9000000000000047',
    'Canara Bank',
    'CNRB0733296',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)

    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    'Sanjay Das',
    'Business 031',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 31
)

    ORDER BY account_id
    LIMIT 1 OFFSET 17
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 73
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 73
)

    ORDER BY account_id
    LIMIT 1 OFFSET 11
)
,
    'Riya Verma',
    'Business 073',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 73
)

    ORDER BY account_id
    LIMIT 1 OFFSET 11
)
,
    NULL,
    NULL,
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 70
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 70
)

    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    'Riya Shah',
    'Business 070',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 70
)

    ORDER BY account_id
    LIMIT 1 OFFSET 90
)
,
    NULL,
    NULL,
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Aakash Shah',
    'Friend 085',
    'EXTERNAL',
    '9000000000000085',
    'Bank of Baroda',
    'HDFC0463876',
    'SAVINGS',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Riya Verma',
    'Personal 044',
    'EXTERNAL',
    '9000000000000044',
    'Union Bank of India',
    'BARB0515907',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 89
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 89
)

    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    'Rohan Mishra',
    'Personal 089',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 89
)

    ORDER BY account_id
    LIMIT 1 OFFSET 23
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Amit Mishra',
    'Friend 023',
    'EXTERNAL',
    '9000000000000023',
    'Union Bank of India',
    'PUNB0528925',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
)
VALUES (
    
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 81
)
,
    
(
    SELECT account_id
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 81
)

    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
,
    'Isha Joshi',
    'Business 081',
    'INTERNAL',
    
(
    SELECT account_number
    FROM accounts
    WHERE customer_id <> 
(
    SELECT customer_id
    FROM customers
    ORDER BY customer_id
    LIMIT 1 OFFSET 81
)

    ORDER BY account_id
    LIMIT 1 OFFSET 67
)
,
    NULL,
    NULL,
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Deepak Rao',
    'Family 026',
    'EXTERNAL',
    '9000000000000026',
    'Bank of Baroda',
    'UBIN0783689',
    'CURRENT',
    'INACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Riya Patel',
    'Savings 081',
    'EXTERNAL',
    '9000000000000081',
    'Punjab National Bank',
    'UTIB0901591',
    'CURRENT',
    'ACTIVE'
);


INSERT INTO beneficiaries (
    customer_id,
    beneficiary_account_id,
    beneficiary_name,
    nickname,
    beneficiary_type,
    beneficiary_account_number,
    bank_name,
    ifsc_code,
    account_type,
    beneficiary_status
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
    'Neha Patel',
    'Savings 077',
    'EXTERNAL',
    '9000000000000077',
    'Union Bank of India',
    'BARB0958706',
    'SAVINGS',
    'ACTIVE'
);


COMMIT;

-- End of beneficiary seed data