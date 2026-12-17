-- PROJECT 9: CUSTOMER ACCOUNT BALANCE ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR
-- Period: January to March 2026

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS balance_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    customer_segment TEXT NOT NULL
);

-- 2. CREATE ACCOUNTS TABLE

CREATE TABLE IF NOT EXISTS balance_accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    opening_balance REAL NOT NULL,
    account_status TEXT NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES balance_customers(customer_id)
);

-- 3. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS balance_transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_date TEXT NOT NULL,
    transaction_type TEXT NOT NULL
        CHECK (transaction_type IN ('Deposit', 'Withdrawal')),
    transaction_amount REAL NOT NULL
        CHECK (transaction_amount > 0),
    FOREIGN KEY (account_id)
        REFERENCES balance_accounts(account_id)
);

-- 4. INSERT CUSTOMERS

INSERT OR IGNORE INTO balance_customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Retail'),
(2, 'Priya Mehta', 'Ahmedabad', 'Premium'),
(3, 'Rohan Patel', 'Pune', 'Retail'),
(4, 'Neha Shah', 'Mumbai', 'Premium'),
(5, 'Karan Desai', 'Surat', 'Corporate'),
(6, 'Ananya Rao', 'Bengaluru', 'Retail');

-- 5. INSERT ACCOUNTS

INSERT OR IGNORE INTO balance_accounts VALUES
(101, 1, 'Savings', 80000, 'Active'),
(102, 2, 'Savings', 250000, 'Active'),
(103, 3, 'Current', 150000, 'Active'),
(104, 4, 'Savings', 400000, 'Active'),
(105, 5, 'Current', 900000, 'Active'),
(106, 6, 'Savings', 60000, 'Inactive');

-- 6. INSERT TRANSACTIONS

INSERT OR IGNORE INTO balance_transactions VALUES
(1, 101, '2026-01-05', 'Deposit', 20000),
(2, 101, '2026-01-10', 'Withdrawal', 5000),
(3, 102, '2026-01-08', 'Deposit', 50000),
(4, 103, '2026-01-12', 'Withdrawal', 15000),
(5, 104, '2026-01-15', 'Deposit', 100000),
(6, 105, '2026-01-20', 'Withdrawal', 75000),
(7, 101, '2026-02-03', 'Withdrawal', 10000),
(8, 102, '2026-02-07', 'Deposit', 30000),
(9, 103, '2026-02-12', 'Deposit', 45000),
(10, 104, '2026-02-15', 'Withdrawal', 25000),
(11, 105, '2026-02-20', 'Deposit', 200000),
(12, 101, '2026-03-01', 'Deposit', 40000),
(13, 102, '2026-03-05', 'Withdrawal', 12000),
(14, 103, '2026-03-10', 'Deposit', 60000),
(15, 104, '2026-03-15', 'Deposit', 90000),
(16, 105, '2026-03-20', 'Withdrawal', 100000);

-- 7. ACCOUNT BALANCE SUMMARY

SELECT
    a.account_id,
    c.customer_name,
    a.account_type,
    a.opening_balance,
    COALESCE(SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
                THEN t.transaction_amount
            WHEN t.transaction_type = 'Withdrawal'
                THEN -t.transaction_amount
            ELSE 0
        END
    ), 0) AS net_cash_flow,
    a.opening_balance + COALESCE(SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
                THEN t.transaction_amount
            WHEN t.transaction_type = 'Withdrawal'
                THEN -t.transaction_amount
            ELSE 0
        END
    ), 0) AS closing_balance
FROM balance_accounts a
JOIN balance_customers c
    ON a.customer_id = c.customer_id
LEFT JOIN balance_transactions t
    ON a.account_id = t.account_id
GROUP BY
    a.account_id,
    c.customer_name,
    a.account_type,
    a.opening_balance
ORDER BY closing_balance DESC;

-- 8. MONTHLY CASH FLOW

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
            THEN transaction_amount
        ELSE 0
    END) AS total_deposits,
    SUM(CASE
        WHEN transaction_type = 'Withdrawal'
            THEN transaction_amount
        ELSE 0
    END) AS total_withdrawals,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
            THEN transaction_amount
        ELSE -transaction_amount
    END) AS net_cash_flow
FROM balance_transactions
GROUP BY strftime('%Y-%m', transaction_date)
ORDER BY month;

-- 9. RUNNING ACCOUNT BALANCE

SELECT
    a.account_id,
    c.customer_name,
    t.transaction_date,
    t.transaction_type,
    t.transaction_amount,
    a.opening_balance +
    SUM(
        CASE
            WHEN t.transaction_type = 'Deposit'
                THEN t.transaction_amount
            ELSE -t.transaction_amount
        END
    ) OVER (
        PARTITION BY a.account_id
        ORDER BY t.transaction_date, t.transaction_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS running_balance
FROM balance_transactions t
JOIN balance_accounts a
    ON t.account_id = a.account_id
JOIN balance_customers c
    ON a.customer_id = c.customer_id
ORDER BY a.account_id, t.transaction_date, t.transaction_id;

-- 10. ACCOUNT BALANCE RECONCILIATION

WITH transaction_totals AS (
    SELECT
        account_id,
        SUM(CASE
            WHEN transaction_type = 'Deposit'
                THEN transaction_amount
            ELSE -transaction_amount
        END) AS net_change
    FROM balance_transactions
    GROUP BY account_id
)
SELECT
    a.account_id,
    a.opening_balance,
    COALESCE(t.net_change, 0) AS net_change,
    a.opening_balance + COALESCE(t.net_change, 0)
        AS calculated_closing_balance
FROM balance_accounts a
LEFT JOIN transaction_totals t
    ON a.account_id = t.account_id
ORDER BY a.account_id;

-- 11. HIGH-BALANCE ACCOUNTS

WITH closing_balances AS (
    SELECT
        a.account_id,
        c.customer_name,
        a.opening_balance +
        COALESCE(SUM(
            CASE
                WHEN t.transaction_type = 'Deposit'
                    THEN t.transaction_amount
                WHEN t.transaction_type = 'Withdrawal'
                    THEN -t.transaction_amount
                ELSE 0
            END
        ), 0) AS closing_balance
    FROM balance_accounts a
    JOIN balance_customers c
        ON a.customer_id = c.customer_id
    LEFT JOIN balance_transactions t
        ON a.account_id = t.account_id
    GROUP BY a.account_id, c.customer_name,
             a.opening_balance
)
SELECT *
FROM closing_balances
WHERE closing_balance >= 300000
ORDER BY closing_balance DESC;

-- 12. ACCOUNT ACTIVITY ANALYSIS

SELECT
    a.account_id,
    c.customer_name,
    a.account_status,
    COUNT(t.transaction_id) AS transaction_count,
    CASE
        WHEN COUNT(t.transaction_id) = 0
            THEN 'NO TRANSACTIONS IN PERIOD'
        ELSE 'TRANSACTIONS RECORDED'
    END AS activity_status
FROM balance_accounts a
JOIN balance_customers c
    ON a.customer_id = c.customer_id
LEFT JOIN balance_transactions t
    ON a.account_id = t.account_id
GROUP BY a.account_id, c.customer_name,
         a.account_status
ORDER BY transaction_count DESC;

-- 13. PREVIOUS TRANSACTION COMPARISON

SELECT
    account_id,
    transaction_date,
    transaction_amount,
    LAG(transaction_amount) OVER (
        PARTITION BY account_id
        ORDER BY transaction_date, transaction_id
    ) AS previous_transaction_amount
FROM balance_transactions
ORDER BY account_id, transaction_date, transaction_id;

-- 14. ACCOUNT PORTFOLIO SUMMARY

WITH account_summary AS (
    SELECT
        a.account_id,
        a.opening_balance,
        a.opening_balance +
        COALESCE(SUM(
            CASE
                WHEN t.transaction_type = 'Deposit'
                    THEN t.transaction_amount
                WHEN t.transaction_type = 'Withdrawal'
                    THEN -t.transaction_amount
                ELSE 0
            END
        ), 0) AS closing_balance
    FROM balance_accounts a
    LEFT JOIN balance_transactions t
        ON a.account_id = t.account_id
    GROUP BY a.account_id, a.opening_balance
)
SELECT
    COUNT(*) AS total_accounts,
    SUM(opening_balance) AS total_opening_balance,
    SUM(closing_balance) AS total_closing_balance,
    ROUND(AVG(closing_balance), 2)
        AS average_closing_balance
FROM account_summary;