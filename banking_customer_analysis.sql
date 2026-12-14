-- PROJECT 3: BANKING CUSTOMER DATABASE ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    registration_date TEXT NOT NULL
);

-- 2. CREATE ACCOUNTS TABLE

CREATE TABLE IF NOT EXISTS accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    account_balance REAL NOT NULL,
    account_status TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id)
);

-- 3. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_date TEXT NOT NULL,
    transaction_type TEXT NOT NULL,
    transaction_amount REAL NOT NULL,
    FOREIGN KEY (account_id)
        REFERENCES accounts(account_id)
);

-- 4. INSERT SAMPLE CUSTOMERS

INSERT OR IGNORE INTO customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Retail', '2025-01-10'),
(2, 'Priya Mehta', 'Ahmedabad', 'Premium', '2025-02-15'),
(3, 'Rohan Patel', 'Pune', 'Retail', '2025-03-20'),
(4, 'Neha Shah', 'Mumbai', 'Premium', '2025-04-05'),
(5, 'Karan Desai', 'Surat', 'Corporate', '2025-05-12'),
(6, 'Ananya Rao', 'Bengaluru', 'Retail', '2025-06-18'),
(7, 'Vikram Joshi', 'Delhi', 'Premium', '2025-07-22'),
(8, 'Sneha Kapoor', 'Hyderabad', 'Corporate', '2025-08-30');

-- 5. INSERT SAMPLE ACCOUNTS

INSERT OR IGNORE INTO accounts VALUES
(101, 1, 'Savings', 85000, 'Active'),
(102, 2, 'Savings', 250000, 'Active'),
(103, 3, 'Current', 120000, 'Active'),
(104, 4, 'Savings', 450000, 'Active'),
(105, 5, 'Current', 950000, 'Active'),
(106, 6, 'Savings', 65000, 'Active'),
(107, 7, 'Savings', 320000, 'Inactive'),
(108, 8, 'Current', 750000, 'Active');

-- 6. INSERT SAMPLE TRANSACTIONS

INSERT OR IGNORE INTO transactions VALUES
(1, 101, '2026-01-05', 'Deposit', 20000),
(2, 101, '2026-01-12', 'Withdrawal', 5000),
(3, 102, '2026-01-08', 'Deposit', 50000),
(4, 103, '2026-01-15', 'Withdrawal', 15000),
(5, 104, '2026-01-20', 'Deposit', 100000),
(6, 105, '2026-01-25', 'Withdrawal', 75000),
(7, 106, '2026-02-03', 'Deposit', 15000),
(8, 107, '2026-02-10', 'Withdrawal', 20000),
(9, 108, '2026-02-15', 'Deposit', 125000),
(10, 101, '2026-02-20', 'Withdrawal', 10000),
(11, 102, '2026-02-22', 'Deposit', 30000),
(12, 105, '2026-02-25', 'Deposit', 200000);

-- 7. VIEW ALL CUSTOMERS

SELECT * FROM customers;

-- 8. CUSTOMER COUNT BY SEGMENT

SELECT
    customer_segment,
    COUNT(*) AS total_customers
FROM customers
GROUP BY customer_segment
ORDER BY total_customers DESC;

-- 9. TOTAL ACCOUNT BALANCE BY ACCOUNT TYPE

SELECT
    account_type,
    COUNT(*) AS total_accounts,
    SUM(account_balance) AS total_balance
FROM accounts
GROUP BY account_type;

-- 10. CUSTOMER ACCOUNT SUMMARY

SELECT
    c.customer_name,
    c.city,
    c.customer_segment,
    a.account_type,
    a.account_balance,
    a.account_status
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
ORDER BY a.account_balance DESC;

-- 11. TRANSACTION SUMMARY BY TYPE

SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY transaction_type;

-- 12. CUSTOMER TRANSACTION ANALYSIS

SELECT
    c.customer_name,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
                THEN t.transaction_amount
            ELSE 0
        END
    ) AS total_deposits,
    SUM(
        CASE
            WHEN t.transaction_type = 'Withdrawal'
                THEN t.transaction_amount
            ELSE 0
        END
    ) AS total_withdrawals
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transactions DESC;

-- 13. HIGH-VALUE CUSTOMERS

SELECT
    c.customer_name,
    c.customer_segment,
    a.account_balance
FROM customers c
JOIN accounts a
    ON c.customer_id = a.customer_id
WHERE a.account_balance >= 300000
ORDER BY a.account_balance DESC;

-- 14. ACCOUNT STATUS ANALYSIS

SELECT
    account_status,
    COUNT(*) AS total_accounts
FROM accounts
GROUP BY account_status;

-- 15. MONTHLY TRANSACTION ANALYSIS

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM transactions
GROUP BY
    strftime('%Y-%m', transaction_date),
    transaction_type
ORDER BY month, transaction_type;