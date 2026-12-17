-- PROJECT 10: BANKING DEPOSITS & WITHDRAWALS ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR
-- Period: January to March 2026

PRAGMA foreign_keys = ON;

-- 1. CREATE BRANCHES TABLE

CREATE TABLE IF NOT EXISTS deposit_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    city TEXT NOT NULL
);

-- 2. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS deposit_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    branch_id INTEGER NOT NULL,
    FOREIGN KEY (branch_id)
        REFERENCES deposit_branches(branch_id)
);

-- 3. CREATE ACCOUNTS TABLE

CREATE TABLE IF NOT EXISTS deposit_accounts (
    account_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    account_type TEXT NOT NULL,
    opening_balance REAL NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES deposit_customers(customer_id)
);

-- 4. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS deposit_transactions (
    transaction_id INTEGER PRIMARY KEY,
    account_id INTEGER NOT NULL,
    transaction_date TEXT NOT NULL,
    transaction_type TEXT NOT NULL
        CHECK (transaction_type IN ('Deposit', 'Withdrawal')),
    transaction_amount REAL NOT NULL
        CHECK (transaction_amount > 0),
    FOREIGN KEY (account_id)
        REFERENCES deposit_accounts(account_id)
);

-- 5. INSERT BRANCHES

INSERT OR IGNORE INTO deposit_branches VALUES
(1, 'Mumbai Central', 'Mumbai'),
(2, 'Ahmedabad Main', 'Ahmedabad'),
(3, 'Pune City', 'Pune'),
(4, 'Bengaluru Central', 'Bengaluru');

-- 6. INSERT CUSTOMERS

INSERT OR IGNORE INTO deposit_customers VALUES
(1, 'Aarav Sharma', 'Retail', 1),
(2, 'Priya Mehta', 'Premium', 2),
(3, 'Rohan Patel', 'Retail', 3),
(4, 'Neha Shah', 'Premium', 1),
(5, 'Karan Desai', 'Corporate', 2),
(6, 'Ananya Rao', 'Retail', 4),
(7, 'Vikram Joshi', 'Premium', 3),
(8, 'Sneha Kapoor', 'Corporate', 4);

-- 7. INSERT ACCOUNTS

INSERT OR IGNORE INTO deposit_accounts VALUES
(101, 1, 'Savings', 80000),
(102, 2, 'Savings', 250000),
(103, 3, 'Current', 150000),
(104, 4, 'Savings', 400000),
(105, 5, 'Current', 900000),
(106, 6, 'Savings', 60000),
(107, 7, 'Savings', 320000),
(108, 8, 'Current', 750000);

-- 8. INSERT TRANSACTIONS

INSERT OR IGNORE INTO deposit_transactions VALUES
(1, 101, '2026-01-05', 'Deposit', 20000),
(2, 101, '2026-01-10', 'Withdrawal', 5000),
(3, 102, '2026-01-08', 'Deposit', 50000),
(4, 103, '2026-01-12', 'Withdrawal', 15000),
(5, 104, '2026-01-15', 'Deposit', 100000),
(6, 105, '2026-01-20', 'Withdrawal', 75000),
(7, 106, '2026-01-25', 'Deposit', 15000),
(8, 107, '2026-01-28', 'Withdrawal', 20000),

(9, 101, '2026-02-03', 'Withdrawal', 10000),
(10, 102, '2026-02-07', 'Deposit', 30000),
(11, 103, '2026-02-12', 'Deposit', 45000),
(12, 104, '2026-02-15', 'Withdrawal', 25000),
(13, 105, '2026-02-20', 'Deposit', 200000),
(14, 106, '2026-02-22', 'Withdrawal', 8000),
(15, 107, '2026-02-25', 'Deposit', 60000),
(16, 108, '2026-02-27', 'Deposit', 125000),

(17, 101, '2026-03-01', 'Deposit', 40000),
(18, 102, '2026-03-05', 'Withdrawal', 12000),
(19, 103, '2026-03-10', 'Deposit', 60000),
(20, 104, '2026-03-15', 'Deposit', 90000),
(21, 105, '2026-03-20', 'Withdrawal', 100000),
(22, 106, '2026-03-22', 'Deposit', 25000),
(23, 107, '2026-03-25', 'Withdrawal', 35000),
(24, 108, '2026-03-28', 'Deposit', 150000);

-- 9. TRANSACTION SUMMARY

SELECT
    transaction_type,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM deposit_transactions
GROUP BY transaction_type;

-- 10. MONTHLY DEPOSIT & WITHDRAWAL ANALYSIS

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
        THEN transaction_amount ELSE 0
    END) AS total_deposits,
    SUM(CASE
        WHEN transaction_type = 'Withdrawal'
        THEN transaction_amount ELSE 0
    END) AS total_withdrawals,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
        THEN transaction_amount
        ELSE -transaction_amount
    END) AS net_cash_flow
FROM deposit_transactions
GROUP BY strftime('%Y-%m', transaction_date)
ORDER BY month;

-- 11. BRANCH-WISE CASH FLOW

SELECT
    b.branch_name,
    SUM(CASE
        WHEN t.transaction_type = 'Deposit'
        THEN t.transaction_amount ELSE 0
    END) AS total_deposits,
    SUM(CASE
        WHEN t.transaction_type = 'Withdrawal'
        THEN t.transaction_amount ELSE 0
    END) AS total_withdrawals,
    SUM(CASE
        WHEN t.transaction_type = 'Deposit'
        THEN t.transaction_amount
        ELSE -t.transaction_amount
    END) AS net_cash_flow
FROM deposit_transactions t
JOIN deposit_accounts a
    ON t.account_id = a.account_id
JOIN deposit_customers c
    ON a.customer_id = c.customer_id
JOIN deposit_branches b
    ON c.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY net_cash_flow DESC;

-- 12. CUSTOMER TRANSACTION ACTIVITY

SELECT
    c.customer_name,
    c.customer_segment,
    COUNT(t.transaction_id) AS total_transactions,
    SUM(CASE
        WHEN t.transaction_type = 'Deposit'
        THEN t.transaction_amount ELSE 0
    END) AS total_deposits,
    SUM(CASE
        WHEN t.transaction_type = 'Withdrawal'
        THEN t.transaction_amount ELSE 0
    END) AS total_withdrawals
FROM deposit_customers c
JOIN deposit_accounts a
    ON c.customer_id = a.customer_id
LEFT JOIN deposit_transactions t
    ON a.account_id = t.account_id
GROUP BY c.customer_id, c.customer_name,
         c.customer_segment
ORDER BY total_transactions DESC;

-- 13. HIGH-VALUE WITHDRAWALS

SELECT
    transaction_id,
    account_id,
    transaction_date,
    transaction_amount
FROM deposit_transactions
WHERE transaction_type = 'Withdrawal'
  AND transaction_amount >= 50000
ORDER BY transaction_amount DESC;

-- 14. DEPOSIT-TO-WITHDRAWAL RATIO

WITH monthly_flows AS (
    SELECT
        strftime('%Y-%m', transaction_date) AS month,
        SUM(CASE
            WHEN transaction_type = 'Deposit'
            THEN transaction_amount ELSE 0
        END) AS deposits,
        SUM(CASE
            WHEN transaction_type = 'Withdrawal'
            THEN transaction_amount ELSE 0
        END) AS withdrawals
    FROM deposit_transactions
    GROUP BY strftime('%Y-%m', transaction_date)
)
SELECT
    month,
    deposits,
    withdrawals,
    ROUND(
        deposits * 1.0 / NULLIF(withdrawals, 0),
        2
    ) AS deposit_withdrawal_ratio
FROM monthly_flows
ORDER BY month;

-- 15. DAILY BANKING ACTIVITY

SELECT
    transaction_date,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS transaction_value
FROM deposit_transactions
GROUP BY transaction_date
ORDER BY transaction_date;

-- 16. MONTHLY DEPOSIT GROWTH

WITH monthly_deposits AS (
    SELECT
        strftime('%Y-%m', transaction_date) AS month,
        SUM(transaction_amount) AS deposits
    FROM deposit_transactions
    WHERE transaction_type = 'Deposit'
    GROUP BY strftime('%Y-%m', transaction_date)
)
SELECT
    month,
    deposits,
    LAG(deposits) OVER (
        ORDER BY month
    ) AS previous_month_deposits,
    ROUND(
        (
            deposits -
            LAG(deposits) OVER (ORDER BY month)
        ) * 100.0 /
        NULLIF(
            LAG(deposits) OVER (ORDER BY month),
            0
        ),
        2
    ) AS deposit_growth_percentage
FROM monthly_deposits
ORDER BY month;

-- 17. BRANCH CASH FLOW RANKING

WITH branch_flows AS (
    SELECT
        b.branch_name,
        SUM(CASE
            WHEN t.transaction_type = 'Deposit'
            THEN t.transaction_amount
            ELSE -t.transaction_amount
        END) AS net_cash_flow
    FROM deposit_transactions t
    JOIN deposit_accounts a
        ON t.account_id = a.account_id
    JOIN deposit_customers c
        ON a.customer_id = c.customer_id
    JOIN deposit_branches b
        ON c.branch_id = b.branch_id
    GROUP BY b.branch_id, b.branch_name
)
SELECT
    branch_name,
    net_cash_flow,
    DENSE_RANK() OVER (
        ORDER BY net_cash_flow DESC
    ) AS branch_rank
FROM branch_flows
ORDER BY branch_rank;

-- 18. BANKING TRANSACTION PORTFOLIO SUMMARY

SELECT
    COUNT(*) AS total_transactions,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
        THEN transaction_amount ELSE 0
    END) AS total_deposits,
    SUM(CASE
        WHEN transaction_type = 'Withdrawal'
        THEN transaction_amount ELSE 0
    END) AS total_withdrawals,
    SUM(CASE
        WHEN transaction_type = 'Deposit'
        THEN transaction_amount
        ELSE -transaction_amount
    END) AS net_cash_flow
FROM deposit_transactions;