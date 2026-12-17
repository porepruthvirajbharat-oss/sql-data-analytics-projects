-- PROJECT 11: BANKING FRAUD TRANSACTION DETECTION
-- Database: SQLite
-- Dataset: Synthetic banking transactions
-- Purpose: Educational transaction monitoring
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS fraud_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    home_city TEXT NOT NULL
);

-- 2. CREATE ACCOUNTS TABLE

CREATE TABLE IF NOT EXISTS fraud_accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES fraud_customers(customer_id)
);

-- 3. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS fraud_transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_datetime TEXT NOT NULL,
    transaction_type TEXT NOT NULL
        CHECK (transaction_type IN ('Deposit', 'Withdrawal', 'Transfer')),
    transaction_amount REAL NOT NULL
        CHECK (transaction_amount > 0),
    transaction_city TEXT NOT NULL,
    transaction_status TEXT NOT NULL
        CHECK (transaction_status IN ('Success', 'Failed')),
    FOREIGN KEY (account_id)
        REFERENCES fraud_accounts(account_id)
);

-- 4. INSERT SYNTHETIC CUSTOMERS

INSERT OR IGNORE INTO fraud_customers VALUES
(1, 'Aarav Sharma', 'Retail', 'Mumbai'),
(2, 'Priya Mehta', 'Premium', 'Ahmedabad'),
(3, 'Rohan Patel', 'Retail', 'Pune'),
(4, 'Neha Shah', 'Premium', 'Mumbai'),
(5, 'Karan Desai', 'Corporate', 'Surat'),
(6, 'Ananya Rao', 'Retail', 'Bengaluru');

-- 5. INSERT ACCOUNTS

INSERT OR IGNORE INTO fraud_accounts VALUES
(101, 1, 'Savings'),
(102, 2, 'Savings'),
(103, 3, 'Current'),
(104, 4, 'Savings'),
(105, 5, 'Current'),
(106, 6, 'Savings');

-- 6. INSERT SYNTHETIC TRANSACTIONS

INSERT OR IGNORE INTO fraud_transactions VALUES
(1, 101, '2026-01-05 09:00:00', 'Deposit', 20000, 'Mumbai', 'Success'),
(2, 101, '2026-01-05 09:05:00', 'Withdrawal', 5000, 'Mumbai', 'Success'),
(3, 102, '2026-01-06 10:00:00', 'Transfer', 250000, 'Ahmedabad', 'Success'),
(4, 103, '2026-01-07 11:00:00', 'Withdrawal', 15000, 'Pune', 'Success'),
(5, 104, '2026-01-08 12:00:00', 'Transfer', 400000, 'Mumbai', 'Success'),
(6, 105, '2026-01-09 14:00:00', 'Deposit', 75000, 'Surat', 'Success'),

(7, 101, '2026-02-01 09:00:00', 'Withdrawal', 10000, 'Mumbai', 'Success'),
(8, 101, '2026-02-01 09:02:00', 'Withdrawal', 12000, 'Mumbai', 'Success'),
(9, 101, '2026-02-01 09:04:00', 'Withdrawal', 15000, 'Mumbai', 'Success'),
(10, 101, '2026-02-01 09:06:00', 'Withdrawal', 18000, 'Mumbai', 'Success'),

(11, 102, '2026-02-03 15:00:00', 'Transfer', 350000, 'Delhi', 'Success'),
(12, 102, '2026-02-03 15:10:00', 'Transfer', 300000, 'Ahmedabad', 'Success'),

(13, 103, '2026-02-05 11:00:00', 'Withdrawal', 50000, 'Pune', 'Failed'),
(14, 103, '2026-02-05 11:02:00', 'Withdrawal', 55000, 'Pune', 'Failed'),
(15, 103, '2026-02-05 11:04:00', 'Withdrawal', 60000, 'Pune', 'Failed'),

(16, 104, '2026-02-07 12:00:00', 'Transfer', 500000, 'Mumbai', 'Success'),
(17, 105, '2026-02-08 14:00:00', 'Transfer', 600000, 'Surat', 'Success'),
(18, 106, '2026-02-09 16:00:00', 'Deposit', 25000, 'Bengaluru', 'Success'),

(19, 101, '2026-03-01 09:00:00', 'Withdrawal', 20000, 'Delhi', 'Success'),
(20, 102, '2026-03-02 10:00:00', 'Transfer', 450000, 'Ahmedabad', 'Success'),
(21, 103, '2026-03-03 11:00:00', 'Deposit', 30000, 'Pune', 'Success'),
(22, 104, '2026-03-04 12:00:00', 'Transfer', 550000, 'Mumbai', 'Success'),
(23, 105, '2026-03-05 13:00:00', 'Withdrawal', 125000, 'Surat', 'Success'),
(24, 106, '2026-03-06 14:00:00', 'Withdrawal', 15000, 'Bengaluru', 'Success');

-- 7. TRANSACTION SUMMARY

SELECT
    transaction_status,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM fraud_transactions
GROUP BY transaction_status;

-- 8. HIGH-VALUE TRANSACTION ALERTS

SELECT
    transaction_id,
    account_id,
    transaction_datetime,
    transaction_amount,
    'HIGH VALUE REVIEW' AS alert_type
FROM fraud_transactions
WHERE transaction_amount >= 300000
  AND transaction_status = 'Success'
ORDER BY transaction_amount DESC;

-- 9. FREQUENT DAILY TRANSACTION ALERTS

SELECT
    account_id,
    DATE(transaction_datetime) AS transaction_date,
    COUNT(*) AS transaction_count
FROM fraud_transactions
GROUP BY account_id, DATE(transaction_datetime)
HAVING COUNT(*) >= 4
ORDER BY transaction_count DESC;

-- 10. RAPID TRANSACTION ANALYSIS

WITH ordered_transactions AS (
    SELECT
        transaction_id,
        account_id,
        transaction_datetime,
        transaction_amount,
        LAG(transaction_datetime) OVER (
            PARTITION BY account_id
            ORDER BY transaction_datetime, transaction_id
        ) AS previous_transaction_time
    FROM fraud_transactions
)
SELECT
    transaction_id,
    account_id,
    transaction_datetime,
    previous_transaction_time,
    ROUND(
        (julianday(transaction_datetime) -
         julianday(previous_transaction_time)) * 24 * 60,
        2
    ) AS minutes_since_previous
FROM ordered_transactions
WHERE previous_transaction_time IS NOT NULL
  AND (
      julianday(transaction_datetime) -
      julianday(previous_transaction_time)
  ) * 24 * 60 <= 5
ORDER BY account_id, transaction_datetime;

-- 11. TRANSACTIONS OUTSIDE HOME CITY

SELECT
    t.transaction_id,
    c.customer_name,
    c.home_city,
    t.transaction_city,
    t.transaction_amount
FROM fraud_transactions t
JOIN fraud_accounts a
    ON t.account_id = a.account_id
JOIN fraud_customers c
    ON a.customer_id = c.customer_id
WHERE t.transaction_city <> c.home_city
ORDER BY t.transaction_amount DESC;

-- 12. MULTIPLE FAILED TRANSACTIONS

SELECT
    account_id,
    COUNT(*) AS failed_transactions,
    SUM(transaction_amount) AS attempted_amount
FROM fraud_transactions
WHERE transaction_status = 'Failed'
GROUP BY account_id
HAVING COUNT(*) >= 3;

-- 13. MONTHLY TRANSACTION MONITORING

SELECT
    strftime('%Y-%m', transaction_datetime) AS month,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Success'
        THEN transaction_amount ELSE 0
    END) AS successful_transaction_value,
    SUM(CASE
        WHEN transaction_status = 'Failed'
        THEN 1 ELSE 0
    END) AS failed_transactions
FROM fraud_transactions
GROUP BY strftime('%Y-%m', transaction_datetime)
ORDER BY month;

-- 14. CUSTOMER-LEVEL TRANSACTION INDICATORS

SELECT
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(CASE
        WHEN t.transaction_amount >= 300000
             AND t.transaction_status = 'Success'
        THEN 1 ELSE 0
    END) AS high_value_count,
    SUM(CASE
        WHEN t.transaction_status = 'Failed'
        THEN 1 ELSE 0
    END) AS failed_count,
    SUM(CASE
        WHEN t.transaction_city <> c.home_city
        THEN 1 ELSE 0
    END) AS outside_city_count
FROM fraud_customers c
JOIN fraud_accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN fraud_transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY high_value_count DESC, failed_count DESC;

-- 15. RULE-BASED TRANSACTION FLAGS

SELECT
    t.transaction_id,
    c.customer_name,
    t.transaction_amount,
    t.transaction_status,
    CASE
        WHEN t.transaction_status = 'Failed'
            THEN 'FAILED TRANSACTION REVIEW'
        WHEN t.transaction_amount >= 300000
            THEN 'HIGH VALUE REVIEW'
        WHEN t.transaction_city <> c.home_city
            THEN 'LOCATION REVIEW'
        ELSE 'NORMAL'
    END AS review_flag
FROM fraud_transactions t
JOIN fraud_accounts a
    ON t.account_id = a.account_id
JOIN fraud_customers c
    ON a.customer_id = c.customer_id
ORDER BY t.transaction_id;

-- 16. TRANSACTION MONITORING SUMMARY

SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Success'
        THEN 1 ELSE 0
    END) AS successful_transactions,
    SUM(CASE
        WHEN transaction_status = 'Failed'
        THEN 1 ELSE 0
    END) AS failed_transactions,
    SUM(CASE
        WHEN transaction_amount >= 300000
             AND transaction_status = 'Success'
        THEN 1 ELSE 0
    END) AS high_value_transactions
FROM fraud_transactions;