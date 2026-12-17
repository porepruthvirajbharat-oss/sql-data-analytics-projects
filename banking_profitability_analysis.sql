-- PROJECT 8: BANKING REVENUE & PROFITABILITY ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking financial data
-- Currency: INR
-- Period: January to March 2026

PRAGMA foreign_keys = ON;

-- 1. CREATE BRANCHES TABLE

CREATE TABLE IF NOT EXISTS bank_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    city TEXT NOT NULL
);

-- 2. CREATE BANKING PRODUCTS TABLE

CREATE TABLE IF NOT EXISTS banking_products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    product_category TEXT NOT NULL
);

-- 3. CREATE FINANCIAL TRANSACTIONS TABLE

CREATE TABLE IF NOT EXISTS banking_financials (
    record_id INTEGER PRIMARY KEY,
    branch_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    financial_month TEXT NOT NULL,
    interest_income REAL NOT NULL DEFAULT 0,
    fee_income REAL NOT NULL DEFAULT 0,
    interest_expense REAL NOT NULL DEFAULT 0,
    operating_expense REAL NOT NULL DEFAULT 0,
    FOREIGN KEY (branch_id)
        REFERENCES bank_branches(branch_id),
    FOREIGN KEY (product_id)
        REFERENCES banking_products(product_id)
);

-- 4. INSERT BANK BRANCHES

INSERT OR IGNORE INTO bank_branches VALUES
(1, 'Mumbai Central', 'Mumbai'),
(2, 'Ahmedabad Main', 'Ahmedabad'),
(3, 'Pune City', 'Pune'),
(4, 'Bengaluru Central', 'Bengaluru');

-- 5. INSERT BANKING PRODUCTS

INSERT OR IGNORE INTO banking_products VALUES
(101, 'Home Loans', 'Lending'),
(102, 'Personal Loans', 'Lending'),
(103, 'Savings Accounts', 'Deposits'),
(104, 'Current Accounts', 'Deposits'),
(105, 'Credit Cards', 'Cards');

-- 6. INSERT SYNTHETIC FINANCIAL RECORDS

INSERT OR IGNORE INTO banking_financials VALUES
(1, 1, 101, '2026-01', 250000, 20000, 40000, 60000),
(2, 1, 105, '2026-01', 120000, 85000, 25000, 45000),
(3, 2, 102, '2026-01', 180000, 30000, 35000, 50000),
(4, 2, 103, '2026-01', 20000, 15000, 75000, 30000),
(5, 3, 101, '2026-01', 200000, 18000, 35000, 55000),
(6, 3, 104, '2026-01', 15000, 40000, 25000, 30000),
(7, 4, 102, '2026-01', 160000, 25000, 30000, 45000),
(8, 4, 105, '2026-01', 100000, 70000, 20000, 40000),

(9, 1, 101, '2026-02', 270000, 22000, 42000, 62000),
(10, 1, 105, '2026-02', 135000, 90000, 27000, 47000),
(11, 2, 102, '2026-02', 190000, 32000, 36000, 52000),
(12, 2, 103, '2026-02', 22000, 16000, 78000, 31000),
(13, 3, 101, '2026-02', 215000, 20000, 37000, 57000),
(14, 3, 104, '2026-02', 18000, 42000, 26000, 31000),
(15, 4, 102, '2026-02', 175000, 27000, 32000, 47000),
(16, 4, 105, '2026-02', 115000, 75000, 22000, 42000),

(17, 1, 101, '2026-03', 290000, 25000, 45000, 65000),
(18, 1, 105, '2026-03', 150000, 95000, 30000, 50000),
(19, 2, 102, '2026-03', 205000, 35000, 38000, 55000),
(20, 2, 103, '2026-03', 25000, 18000, 80000, 32000),
(21, 3, 101, '2026-03', 230000, 22000, 40000, 60000),
(22, 3, 104, '2026-03', 20000, 45000, 28000, 32000),
(23, 4, 102, '2026-03', 190000, 30000, 35000, 50000),
(24, 4, 105, '2026-03', 125000, 80000, 25000, 45000);

-- 7. OVERALL BANKING PROFITABILITY

SELECT
    SUM(interest_income) AS total_interest_income,
    SUM(fee_income) AS total_fee_income,
    SUM(interest_expense) AS total_interest_expense,
    SUM(operating_expense) AS total_operating_expense,
    SUM(
        interest_income + fee_income
        - interest_expense - operating_expense
    ) AS net_profit
FROM banking_financials;

-- 8. MONTHLY PROFITABILITY ANALYSIS

SELECT
    financial_month,
    SUM(interest_income + fee_income) AS total_revenue,
    SUM(interest_expense + operating_expense) AS total_cost,
    SUM(
        interest_income + fee_income
        - interest_expense - operating_expense
    ) AS net_profit
FROM banking_financials
GROUP BY financial_month
ORDER BY financial_month;

-- 9. BRANCH-WISE PROFITABILITY

SELECT
    b.branch_name,
    b.city,
    SUM(f.interest_income + f.fee_income) AS revenue,
    SUM(f.interest_expense + f.operating_expense) AS cost,
    SUM(
        f.interest_income + f.fee_income
        - f.interest_expense - f.operating_expense
    ) AS net_profit
FROM banking_financials f
JOIN bank_branches b
    ON f.branch_id = b.branch_id
GROUP BY b.branch_id, b.branch_name, b.city
ORDER BY net_profit DESC;

-- 10. PRODUCT-WISE PROFITABILITY

SELECT
    p.product_name,
    p.product_category,
    SUM(f.interest_income + f.fee_income) AS revenue,
    SUM(f.interest_expense + f.operating_expense) AS cost,
    SUM(
        f.interest_income + f.fee_income
        - f.interest_expense - f.operating_expense
    ) AS net_profit
FROM banking_financials f
JOIN banking_products p
    ON f.product_id = p.product_id
GROUP BY p.product_id, p.product_name, p.product_category
ORDER BY net_profit DESC;

-- 11. NET INTEREST INCOME

SELECT
    financial_month,
    SUM(interest_income) AS interest_income,
    SUM(interest_expense) AS interest_expense,
    SUM(interest_income - interest_expense)
        AS net_interest_income
FROM banking_financials
GROUP BY financial_month
ORDER BY financial_month;

-- 12. COST-TO-INCOME RATIO

SELECT
    financial_month,
    ROUND(
        SUM(operating_expense) * 100.0 /
        NULLIF(SUM(interest_income + fee_income
                   - interest_expense), 0),
        2
    ) AS cost_to_income_percentage
FROM banking_financials
GROUP BY financial_month
ORDER BY financial_month;

-- 13. PROFIT MARGIN ANALYSIS

SELECT
    financial_month,
    ROUND(
        SUM(
            interest_income + fee_income
            - interest_expense - operating_expense
        ) * 100.0 /
        NULLIF(SUM(interest_income + fee_income), 0),
        2
    ) AS profit_margin_percentage
FROM banking_financials
GROUP BY financial_month
ORDER BY financial_month;

-- 14. MONTHLY PROFIT GROWTH

WITH monthly_profit AS (
    SELECT
        financial_month,
        SUM(
            interest_income + fee_income
            - interest_expense - operating_expense
        ) AS net_profit
    FROM banking_financials
    GROUP BY financial_month
)

SELECT
    financial_month,
    net_profit,
    LAG(net_profit) OVER (
        ORDER BY financial_month
    ) AS previous_month_profit,
    ROUND(
        (net_profit - LAG(net_profit) OVER (
            ORDER BY financial_month
        )) * 100.0 /
        NULLIF(LAG(net_profit) OVER (
            ORDER BY financial_month
        ), 0),
        2
    ) AS profit_growth_percentage
FROM monthly_profit
ORDER BY financial_month;

-- 15. BRANCH PROFITABILITY RANKING

WITH branch_profit AS (
    SELECT
        b.branch_name,
        SUM(
            f.interest_income + f.fee_income
            - f.interest_expense - f.operating_expense
        ) AS net_profit
    FROM banking_financials f
    JOIN bank_branches b
        ON f.branch_id = b.branch_id
    GROUP BY b.branch_id, b.branch_name
)

SELECT
    branch_name,
    net_profit,
    DENSE_RANK() OVER (
        ORDER BY net_profit DESC
    ) AS profitability_rank
FROM branch_profit
ORDER BY profitability_rank;

-- 16. PORTFOLIO SUMMARY

SELECT
    COUNT(*) AS financial_records,
    COUNT(DISTINCT branch_id) AS total_branches,
    COUNT(DISTINCT product_id) AS products_with_activity,
    SUM(interest_income + fee_income) AS total_revenue,
    SUM(interest_expense + operating_expense) AS total_cost,
    SUM(
        interest_income + fee_income
        - interest_expense - operating_expense
    ) AS net_profit
FROM banking_financials;