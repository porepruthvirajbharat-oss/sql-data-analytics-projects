-- PROJECT 6: CREDIT CARD TRANSACTION ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS cc_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    customer_segment TEXT NOT NULL
);

-- 2. CREATE CREDIT CARDS TABLE

CREATE TABLE IF NOT EXISTS credit_cards (
    card_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    card_type TEXT NOT NULL,
    credit_limit REAL NOT NULL CHECK (credit_limit > 0),
    outstanding_balance REAL NOT NULL
        CHECK (outstanding_balance >= 0),
    FOREIGN KEY (customer_id)
        REFERENCES cc_customers(customer_id)
);

-- 3. CREATE TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS cc_transactions (
    transaction_id INTEGER PRIMARY KEY,
    card_id INTEGER NOT NULL,
    transaction_date TEXT NOT NULL,
    merchant_category TEXT NOT NULL,
    transaction_amount REAL NOT NULL
        CHECK (transaction_amount > 0),
    transaction_status TEXT NOT NULL
        CHECK (transaction_status IN ('Approved', 'Declined')),
    FOREIGN KEY (card_id)
        REFERENCES credit_cards(card_id)
);

-- 4. INSERT CUSTOMERS

INSERT OR IGNORE INTO cc_customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Retail'),
(2, 'Priya Mehta', 'Ahmedabad', 'Premium'),
(3, 'Rohan Patel', 'Pune', 'Retail'),
(4, 'Neha Shah', 'Mumbai', 'Premium'),
(5, 'Karan Desai', 'Surat', 'Corporate'),
(6, 'Ananya Rao', 'Bengaluru', 'Retail');

-- 5. INSERT CREDIT CARDS

INSERT OR IGNORE INTO credit_cards VALUES
(101, 1, 'Classic', 100000, 45000),
(102, 2, 'Gold', 250000, 120000),
(103, 3, 'Classic', 80000, 30000),
(104, 4, 'Platinum', 500000, 275000),
(105, 5, 'Corporate', 750000, 450000),
(106, 6, 'Gold', 200000, 95000);

-- 6. INSERT TRANSACTIONS

INSERT OR IGNORE INTO cc_transactions VALUES
(1, 101, '2026-01-05', 'Shopping', 12000, 'Approved'),
(2, 101, '2026-01-12', 'Groceries', 5000, 'Approved'),
(3, 102, '2026-01-08', 'Travel', 45000, 'Approved'),
(4, 103, '2026-01-15', 'Fuel', 3500, 'Approved'),
(5, 104, '2026-01-20', 'Electronics', 85000, 'Approved'),
(6, 105, '2026-01-25', 'Business', 120000, 'Approved'),
(7, 106, '2026-02-03', 'Shopping', 18000, 'Approved'),
(8, 101, '2026-02-10', 'Travel', 25000, 'Approved'),
(9, 102, '2026-02-15', 'Dining', 8000, 'Approved'),
(10, 103, '2026-02-18', 'Shopping', 15000, 'Declined'),
(11, 104, '2026-02-22', 'Travel', 65000, 'Approved'),
(12, 105, '2026-02-25', 'Business', 175000, 'Approved'),
(13, 106, '2026-03-01', 'Groceries', 7000, 'Approved'),
(14, 101, '2026-03-05', 'Shopping', 14000, 'Approved'),
(15, 102, '2026-03-10', 'Travel', 55000, 'Approved'),
(16, 103, '2026-03-15', 'Fuel', 4500, 'Approved'),
(17, 104, '2026-03-20', 'Electronics', 95000, 'Approved'),
(18, 105, '2026-03-25', 'Business', 200000, 'Approved');

-- 7. TRANSACTION STATUS ANALYSIS

SELECT
    transaction_status,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_amount
FROM cc_transactions
GROUP BY transaction_status;

-- 8. MONTHLY APPROVED SPENDING

SELECT
    strftime('%Y-%m', transaction_date) AS month,
    COUNT(*) AS approved_transactions,
    SUM(transaction_amount) AS total_spending
FROM cc_transactions
WHERE transaction_status = 'Approved'
GROUP BY strftime('%Y-%m', transaction_date)
ORDER BY month;

-- 9. MERCHANT CATEGORY ANALYSIS

SELECT
    merchant_category,
    COUNT(*) AS transaction_count,
    SUM(transaction_amount) AS total_spending
FROM cc_transactions
WHERE transaction_status = 'Approved'
GROUP BY merchant_category
ORDER BY total_spending DESC;

-- 10. CUSTOMER CREDIT UTILIZATION

SELECT
    c.customer_name,
    cc.card_type,
    cc.credit_limit,
    cc.outstanding_balance,
    ROUND(
        cc.outstanding_balance * 100.0 /
        cc.credit_limit,
        2
    ) AS utilization_percentage
FROM credit_cards cc
JOIN cc_customers c
    ON cc.customer_id = c.customer_id
ORDER BY utilization_percentage DESC;

-- 11. HIGH-VALUE APPROVED TRANSACTIONS

SELECT
    transaction_id,
    card_id,
    transaction_date,
    merchant_category,
    transaction_amount
FROM cc_transactions
WHERE transaction_status = 'Approved'
  AND transaction_amount >= 75000
ORDER BY transaction_amount DESC;

-- 12. CUSTOMER SPENDING ANALYSIS

SELECT
    c.customer_name,
    COUNT(t.transaction_id) AS approved_transactions,
    COALESCE(SUM(t.transaction_amount), 0)
        AS total_spending
FROM cc_customers c
JOIN credit_cards cc
    ON c.customer_id = cc.customer_id
LEFT JOIN cc_transactions t
    ON cc.card_id = t.card_id
    AND t.transaction_status = 'Approved'
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

-- 13. CREDIT UTILIZATION FLAGS

SELECT
    c.customer_name,
    cc.credit_limit,
    cc.outstanding_balance,
    ROUND(
        cc.outstanding_balance * 100.0 /
        cc.credit_limit,
        2
    ) AS utilization_percentage,
    CASE
        WHEN cc.outstanding_balance * 100.0 /
             cc.credit_limit >= 75
            THEN 'HIGH UTILIZATION'
        WHEN cc.outstanding_balance * 100.0 /
             cc.credit_limit >= 50
            THEN 'MODERATE UTILIZATION'
        ELSE 'LOW UTILIZATION'
    END AS utilization_flag
FROM credit_cards cc
JOIN cc_customers c
    ON cc.customer_id = c.customer_id
ORDER BY utilization_percentage DESC;

-- 14. MONTHLY CUSTOMER SPENDING RANK

WITH monthly_spending AS (
    SELECT
        c.customer_name,
        strftime('%Y-%m', t.transaction_date) AS month,
        SUM(t.transaction_amount) AS spending
    FROM cc_customers c
    JOIN credit_cards cc
        ON c.customer_id = cc.customer_id
    JOIN cc_transactions t
        ON cc.card_id = t.card_id
    WHERE t.transaction_status = 'Approved'
    GROUP BY c.customer_id,
             strftime('%Y-%m', t.transaction_date)
)

SELECT
    customer_name,
    month,
    spending,
    DENSE_RANK() OVER (
        PARTITION BY month
        ORDER BY spending DESC
    ) AS spending_rank
FROM monthly_spending
ORDER BY month, spending_rank;

-- 15. PREVIOUS APPROVED TRANSACTION

SELECT
    card_id,
    transaction_date,
    transaction_amount,
    LAG(transaction_amount) OVER (
        PARTITION BY card_id
        ORDER BY transaction_date, transaction_id
    ) AS previous_transaction_amount
FROM cc_transactions
WHERE transaction_status = 'Approved'
ORDER BY card_id, transaction_date;

-- 16. CREDIT CARD PORTFOLIO SUMMARY

SELECT
    COUNT(*) AS total_cards,
    SUM(credit_limit) AS total_credit_limit,
    SUM(outstanding_balance) AS total_outstanding,
    ROUND(
        SUM(outstanding_balance) * 100.0 /
        SUM(credit_limit),
        2
    ) AS portfolio_utilization_percentage
FROM credit_cards;