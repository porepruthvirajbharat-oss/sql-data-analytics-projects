-- PROJECT 13: AML TRANSACTION MONITORING
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR
-- Purpose: Educational AML analytics

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS aml_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    residence_country TEXT NOT NULL,
    kyc_status TEXT NOT NULL
        CHECK (kyc_status IN (
            'Verified', 'Pending', 'Expired'
        ))
);

-- 2. CREATE ACCOUNTS TABLE

CREATE TABLE IF NOT EXISTS aml_accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    account_status TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES aml_customers(customer_id)
);

-- 3. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS aml_transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_datetime TEXT NOT NULL,
    transaction_type TEXT NOT NULL
        CHECK (transaction_type IN (
            'Deposit', 'Withdrawal', 'Transfer'
        )),
    transaction_amount INTEGER NOT NULL
        CHECK (transaction_amount > 0),
    destination_country TEXT NOT NULL,
    transaction_status TEXT NOT NULL
        CHECK (transaction_status IN (
            'Completed', 'Pending', 'Rejected'
        )),
    FOREIGN KEY (account_id)
        REFERENCES aml_accounts(account_id)
);

-- 4. INSERT SYNTHETIC CUSTOMERS

INSERT OR IGNORE INTO aml_customers VALUES
(1, 'Customer A', 'Retail', 'India', 'Verified'),
(2, 'Customer B', 'Premium', 'India', 'Verified'),
(3, 'Customer C', 'Retail', 'India', 'Pending'),
(4, 'Customer D', 'Corporate', 'India', 'Verified'),
(5, 'Customer E', 'Corporate', 'India', 'Expired'),
(6, 'Customer F', 'Retail', 'India', 'Verified'),
(7, 'Customer G', 'Premium', 'India', 'Verified'),
(8, 'Customer H', 'Retail', 'India', 'Pending');

-- 5. INSERT ACCOUNTS

INSERT OR IGNORE INTO aml_accounts VALUES
(101, 1, 'Savings', 'Active'),
(102, 2, 'Savings', 'Active'),
(103, 3, 'Savings', 'Active'),
(104, 4, 'Current', 'Active'),
(105, 5, 'Current', 'Active'),
(106, 6, 'Savings', 'Active'),
(107, 7, 'Savings', 'Active'),
(108, 8, 'Savings', 'Active');

-- 6. INSERT SYNTHETIC TRANSACTIONS

INSERT OR IGNORE INTO aml_transactions VALUES
(1, 101, '2026-01-05 09:00:00', 'Deposit', 25000, 'India', 'Completed'),
(2, 102, '2026-01-06 10:00:00', 'Transfer', 150000, 'USA', 'Completed'),
(3, 103, '2026-01-07 11:00:00', 'Deposit', 35000, 'India', 'Completed'),
(4, 104, '2026-01-08 12:00:00', 'Transfer', 450000, 'UK', 'Completed'),
(5, 105, '2026-01-09 13:00:00', 'Transfer', 250000, 'India', 'Pending'),
(6, 106, '2026-01-10 14:00:00', 'Withdrawal', 15000, 'India', 'Completed'),
(7, 107, '2026-01-11 15:00:00', 'Transfer', 180000, 'Singapore', 'Completed'),
(8, 108, '2026-01-12 16:00:00', 'Deposit', 40000, 'India', 'Completed'),

(9, 101, '2026-02-01 09:00:00', 'Deposit', 30000, 'India', 'Completed'),
(10, 102, '2026-02-03 10:00:00', 'Transfer', 220000, 'USA', 'Completed'),
(11, 103, '2026-02-05 11:00:00', 'Transfer', 65000, 'India', 'Pending'),
(12, 104, '2026-02-07 12:00:00', 'Transfer', 500000, 'Germany', 'Completed'),
(13, 105, '2026-02-09 13:00:00', 'Transfer', 350000, 'India', 'Rejected'),
(14, 106, '2026-02-11 14:00:00', 'Deposit', 20000, 'India', 'Completed'),
(15, 107, '2026-02-13 15:00:00', 'Transfer', 200000, 'Singapore', 'Completed'),
(16, 108, '2026-02-15 16:00:00', 'Withdrawal', 10000, 'India', 'Completed'),

(17, 101, '2026-03-01 09:00:00', 'Withdrawal', 20000, 'India', 'Completed'),
(18, 102, '2026-03-03 10:00:00', 'Transfer', 300000, 'USA', 'Completed'),
(19, 103, '2026-03-05 11:00:00', 'Deposit', 45000, 'India', 'Completed'),
(20, 104, '2026-03-07 12:00:00', 'Transfer', 600000, 'UK', 'Completed'),
(21, 105, '2026-03-09 13:00:00', 'Transfer', 400000, 'India', 'Pending'),
(22, 106, '2026-03-11 14:00:00', 'Withdrawal', 25000, 'India', 'Completed'),
(23, 107, '2026-03-13 15:00:00', 'Transfer', 250000, 'Singapore', 'Completed'),
(24, 108, '2026-03-15 16:00:00', 'Deposit', 55000, 'India', 'Completed');

-- 7. CREATE DATABASE INDEXES

CREATE INDEX IF NOT EXISTS idx_aml_account
ON aml_transactions(account_id);

CREATE INDEX IF NOT EXISTS idx_aml_datetime
ON aml_transactions(transaction_datetime);

-- 8. CREATE CONSOLIDATED AML VIEW

CREATE VIEW IF NOT EXISTS aml_monitoring_view AS
SELECT
    t.transaction_id,
    t.account_id,
    c.customer_id,
    c.customer_name,
    c.customer_segment,
    c.kyc_status,
    c.residence_country,
    t.transaction_datetime,
    t.transaction_type,
    t.transaction_amount,
    t.destination_country,
    t.transaction_status,
    CASE
        WHEN t.destination_country <> c.residence_country
            THEN 'Cross-border'
        ELSE 'Domestic'
    END AS transaction_scope
FROM aml_transactions t
JOIN aml_accounts a
    ON t.account_id = a.account_id
JOIN aml_customers c
    ON a.customer_id = c.customer_id;

-- 9. TRANSACTION STATUS SUMMARY

SELECT
    transaction_status,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS transaction_value
FROM aml_monitoring_view
GROUP BY transaction_status;

-- 10. KYC STATUS ANALYSIS

SELECT
    kyc_status,
    COUNT(*) AS customer_count
FROM aml_customers
GROUP BY kyc_status;

-- 11. CUSTOMER RECORDS REQUIRING KYC REVIEW

SELECT
    customer_id,
    customer_name,
    customer_segment,
    kyc_status
FROM aml_customers
WHERE kyc_status <> 'Verified'
ORDER BY customer_id;

-- 12. DOMESTIC AND CROSS-BORDER ANALYSIS

SELECT
    transaction_scope,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS transaction_value
FROM aml_monitoring_view
WHERE transaction_status = 'Completed'
GROUP BY transaction_scope;

-- 13. DESTINATION COUNTRY ANALYSIS

SELECT
    destination_country,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS transaction_value
FROM aml_monitoring_view
WHERE transaction_status = 'Completed'
GROUP BY destination_country
ORDER BY transaction_value DESC;

-- 14. MONTHLY TRANSACTION MONITORING

SELECT
    strftime('%Y-%m', transaction_datetime) AS month,
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Completed'
        THEN transaction_amount ELSE 0
    END) AS completed_transaction_value,
    SUM(CASE
        WHEN transaction_status = 'Pending'
        THEN 1 ELSE 0
    END) AS pending_transactions,
    SUM(CASE
        WHEN transaction_status = 'Rejected'
        THEN 1 ELSE 0
    END) AS rejected_transactions
FROM aml_monitoring_view
GROUP BY strftime('%Y-%m', transaction_datetime)
ORDER BY month;

-- 15. CUSTOMER TRANSACTION ACTIVITY

SELECT
    customer_id,
    customer_name,
    customer_segment,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_transaction_value,
    ROUND(AVG(transaction_amount), 2)
        AS average_transaction_value
FROM aml_monitoring_view
WHERE transaction_status = 'Completed'
GROUP BY customer_id, customer_name, customer_segment
ORDER BY total_transaction_value DESC;

-- 16. PREVIOUS TRANSACTION COMPARISON

WITH transaction_history AS (
    SELECT
        account_id,
        transaction_datetime,
        transaction_amount,
        LAG(transaction_amount) OVER (
            PARTITION BY account_id
            ORDER BY transaction_datetime, transaction_id
        ) AS previous_amount
    FROM aml_transactions
    WHERE transaction_status = 'Completed'
)
SELECT
    account_id,
    transaction_datetime,
    transaction_amount,
    previous_amount,
    transaction_amount - previous_amount
        AS amount_difference
FROM transaction_history
ORDER BY account_id, transaction_datetime;

-- 17. CUMULATIVE TRANSACTION VALUES

SELECT
    account_id,
    transaction_datetime,
    transaction_amount,
    SUM(transaction_amount) OVER (
        PARTITION BY account_id
        ORDER BY transaction_datetime, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_transaction_value
FROM aml_transactions
WHERE transaction_status = 'Completed'
ORDER BY account_id, transaction_datetime;

-- 18. CREATE EDUCATIONAL REVIEW ALERTS

CREATE VIEW IF NOT EXISTS aml_review_alerts AS
SELECT
    transaction_id,
    customer_id,
    account_id,
    transaction_datetime,
    transaction_amount,
    'KYC REVIEW' AS alert_type
FROM aml_monitoring_view
WHERE kyc_status <> 'Verified'

UNION ALL

SELECT
    transaction_id,
    customer_id,
    account_id,
    transaction_datetime,
    transaction_amount,
    'TRANSACTION STATUS REVIEW' AS alert_type
FROM aml_monitoring_view
WHERE transaction_status IN (
    'Pending', 'Rejected'
);

-- 19. ALERT SUMMARY

SELECT
    alert_type,
    COUNT(*) AS alert_count
FROM aml_review_alerts
GROUP BY alert_type;

-- 20. ALERT INVESTIGATION REPORT

SELECT
    transaction_id,
    customer_id,
    account_id,
    transaction_datetime,
    transaction_amount,
    alert_type
FROM aml_review_alerts
ORDER BY transaction_datetime, alert_type;

-- 21. MONTHLY ALERT REPORTING

SELECT
    strftime('%Y-%m', transaction_datetime) AS month,
    alert_type,
    COUNT(*) AS alert_count
FROM aml_review_alerts
GROUP BY month, alert_type
ORDER BY month, alert_type;

-- 22. FINAL AML MONITORING SUMMARY

SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_status = 'Completed'
        THEN 1 ELSE 0
    END) AS completed_transactions,
    SUM(CASE
        WHEN transaction_status = 'Pending'
        THEN 1 ELSE 0
    END) AS pending_transactions,
    SUM(CASE
        WHEN transaction_status = 'Rejected'
        THEN 1 ELSE 0
    END) AS rejected_transactions
FROM aml_transactions;

-- 23. DATA VALIDATION

SELECT
    (SELECT COUNT(*) FROM aml_customers)
        AS total_customers,
    (SELECT COUNT(*) FROM aml_accounts)
        AS total_accounts,
    (SELECT COUNT(*) FROM aml_transactions)
        AS total_transactions,
    (SELECT COUNT(*) FROM aml_review_alerts)
        AS total_alerts;

PRAGMA foreign_key_check;