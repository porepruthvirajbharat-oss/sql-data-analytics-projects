-- PROJECT 4: RETAIL BANKING TRANSACTION ANALYSIS
-- Synthetic banking dataset for educational purposes
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMER TABLE

CREATE TABLE IF NOT EXISTS retail_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    customer_segment TEXT NOT NULL
);

-- 2. CREATE ACCOUNT TABLE

CREATE TABLE IF NOT EXISTS retail_accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    opening_balance REAL NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES retail_customers(customer_id)
);

-- 3. CREATE TRANSACTION TABLE

CREATE TABLE IF NOT EXISTS retail_transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_date TEXT NOT NULL,
    transaction_type TEXT NOT NULL
        CHECK (transaction_type IN ('Deposit', 'Withdrawal')),
    transaction_amount REAL NOT NULL
        CHECK (transaction_amount > 0),
    FOREIGN KEY (account_id)
        REFERENCES retail_accounts(account_id)
);

-- 4. INSERT SAMPLE CUSTOMERS

INSERT OR IGNORE INTO retail_customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Retail'),
(2, 'Priya Mehta', 'Ahmedabad', 'Premium'),
(3, 'Rohan Patel', 'Pune', 'Retail'),
(4, 'Neha Shah', 'Mumbai', 'Premium'),
(5, 'Karan Desai', 'Surat', 'Corporate'),
(6, 'Ananya Rao', 'Bengaluru', 'Retail');

-- 5. INSERT SAMPLE ACCOUNTS

INSERT OR IGNORE INTO retail_accounts VALUES
(101, 1, 'Savings', 80000),
(102, 2, 'Savings', 250000),
(103, 3, 'Current', 150000),
(104, 4, 'Savings', 400000),
(105, 5, 'Current', 900000),
(106, 6, 'Savings', 60000);

-- 6. INSERT SAMPLE TRANSACTIONS

INSERT OR IGNORE INTO retail_transactions VALUES
(1, 101, '2026-01-05', 'Deposit', 20000),
(2, 101, '2026-01-10', 'Withdrawal', 5000),
(3, 102, '2026-01-08', 'Deposit', 50000),
(4, 103, '2026-01-12', 'Withdrawal', 15000),
(5, 104, '2026-01-15', 'Deposit', 100000),
(6, 105, '2026-01-20', 'Withdrawal', 75000),
(7, 106, '2026-01-25', 'Deposit', 15000),
(8, 101, '2026-02-03', 'Withdrawal', 10000),
(9, 102, '2026-02-07', 'Deposit', 30000),
(10, 103, '2026-02-12', 'Deposit', 45000),
(11, 104, '2026-02-15', 'Withdrawal', 25000),
(12, 105, '2026-02-20', 'Deposit', 200000),
(13, 106, '2026-02-22', 'Withdrawal', 8000),
(14, 101, '2026-03-01', 'Deposit', 40000),
(15, 102, '2026-03-05', 'Withdrawal', 12000),
(16, 103, '2026-03-10', 'Deposit', 60000),
(17, 104, '2026-03-15', 'Deposit', 90000),
(18, 105, '2026-03-20', 'Withdrawal', 100000);

-- 7. TRANSACTION SUMMARY

SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM retail_transactions
GROUP BY transaction_type;

-- 8. MONTHLY TRANSACTION ANALYSIS

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM retail_transactions
GROUP BY
    strftime('%Y-%m', transaction_date),
    transaction_type
ORDER BY month, transaction_type;

-- 9. CUSTOMER TRANSACTION ACTIVITY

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
FROM retail_customers c
JOIN retail_accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN retail_transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_transactions DESC;

-- 10. HIGH-VALUE TRANSACTIONS

SELECT
    transaction_id,
    account_id,
    transaction_date,
    transaction_type,
    transaction_amount
FROM retail_transactions
WHERE transaction_amount >= 75000
ORDER BY transaction_amount DESC;

-- 11. ACCOUNT CASH FLOW ANALYSIS

SELECT
    a.account_id,
    c.customer_name,
    a.opening_balance,
    SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
            THEN t.transaction_amount
            ELSE -t.transaction_amount
        END
    ) AS net_cash_flow,
    a.opening_balance +
    SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
            THEN t.transaction_amount
            ELSE -t.transaction_amount
        END
    ) AS closing_balance
FROM retail_accounts a
JOIN retail_customers c
    ON a.customer_id = c.customer_id
LEFT JOIN retail_transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_id, c.customer_name, a.opening_balance
ORDER BY closing_balance DESC;

-- 12. RUNNING ACCOUNT BALANCE

SELECT
    account_id,
    transaction_date,
    transaction_id,
    transaction_type,
    transaction_amount,
    SUM(
        CASE
            WHEN transaction_type = 'Deposit'
            THEN transaction_amount
            ELSE -transaction_amount
        END
    ) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_net_cash_flow
FROM retail_transactions
ORDER BY account_id, transaction_date, transaction_id;

-- 13. PREVIOUS TRANSACTION ANALYSIS

SELECT
    account_id,
    transaction_date,
    transaction_amount,
    LAG(transaction_amount) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
    ) AS previous_transaction_amount
FROM retail_transactions
ORDER BY account_id, transaction_date;

-- 14. CUSTOMER TRANSACTION RANKING

SELECT
    c.customer_name,
    t.transaction_amount,
    ROW_NUMBER() OVER (
        PARTITION BY c.customer_id
        ORDER BY t.transaction_amount DESC, t.transaction_id
    ) AS transaction_rank
FROM retail_customers c
JOIN retail_accounts a
    ON c.customer_id = a.customer_id
JOIN retail_transactions t
    ON a.account_id = t.account_id
ORDER BY c.customer_name, transaction_rank;

-- 15. POTENTIAL HIGH-VALUE TRANSACTION FLAGS

SELECT
    transaction_id,
    account_id,
    transaction_date,
    transaction_amount,
    CASE
        WHEN transaction_amount >= 100000
            THEN 'REVIEW HIGH VALUE'
        ELSE 'NORMAL'
    END AS transaction_flag
FROM retail_transactions
ORDER BY transaction_amount DESC;