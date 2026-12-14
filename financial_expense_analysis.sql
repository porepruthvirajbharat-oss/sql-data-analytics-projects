-- PROJECT 2: FINANCIAL EXPENSE & BUDGET ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic financial data
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE DEPARTMENTS TABLE

CREATE TABLE IF NOT EXISTS departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

-- 2. CREATE BUDGETS TABLE

CREATE TABLE IF NOT EXISTS budgets (
    budget_id INTEGER PRIMARY KEY,
    department_id INTEGER NOT NULL,
    budget_month TEXT NOT NULL,
    budget_amount REAL NOT NULL CHECK (budget_amount >= 0),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id),
    UNIQUE (department_id, budget_month)
);

-- 3. CREATE EXPENSES TABLE

CREATE TABLE IF NOT EXISTS expenses (
    expense_id INTEGER PRIMARY KEY,
    department_id INTEGER NOT NULL,
    expense_date TEXT NOT NULL,
    expense_category TEXT NOT NULL,
    expense_amount REAL NOT NULL CHECK (expense_amount >= 0),
    FOREIGN KEY (department_id)
        REFERENCES departments(department_id)
);

-- 4. INSERT DEPARTMENTS

INSERT OR IGNORE INTO departments VALUES
(1, 'Information Technology'),
(2, 'Cybersecurity'),
(3, 'Finance'),
(4, 'Human Resources'),
(5, 'Operations');

-- 5. INSERT MONTHLY BUDGETS

INSERT OR IGNORE INTO budgets VALUES
(1, 1, '2026-01', 150000),
(2, 2, '2026-01', 200000),
(3, 3, '2026-01', 100000),
(4, 4, '2026-01', 80000),
(5, 5, '2026-01', 120000),

(6, 1, '2026-02', 160000),
(7, 2, '2026-02', 210000),
(8, 3, '2026-02', 110000),
(9, 4, '2026-02', 85000),
(10, 5, '2026-02', 125000);

-- 6. INSERT EXPENSE TRANSACTIONS

INSERT OR IGNORE INTO expenses VALUES
(1, 1, '2026-01-05', 'Software Licenses', 65000),
(2, 1, '2026-01-15', 'IT Infrastructure', 45000),
(3, 2, '2026-01-08', 'Security Tools', 120000),
(4, 2, '2026-01-20', 'Security Services', 95000),
(5, 3, '2026-01-10', 'Consulting', 45000),
(6, 3, '2026-01-25', 'Audit Expenses', 35000),
(7, 4, '2026-01-12', 'Recruitment', 40000),
(8, 5, '2026-01-18', 'Operations', 90000),

(9, 1, '2026-02-05', 'Software Licenses', 70000),
(10, 1, '2026-02-17', 'Cloud Services', 55000),
(11, 2, '2026-02-08', 'Security Tools', 130000),
(12, 2, '2026-02-22', 'Security Services', 100000),
(13, 3, '2026-02-10', 'Consulting', 50000),
(14, 3, '2026-02-26', 'Audit Expenses', 40000),
(15, 4, '2026-02-14', 'Recruitment', 45000),
(16, 5, '2026-02-19', 'Operations', 105000);

-- 7. TOTAL BUDGET BY DEPARTMENT

SELECT
    d.department_name,
    SUM(b.budget_amount) AS total_budget
FROM budgets b
JOIN departments d
    ON b.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_budget DESC;

-- 8. TOTAL EXPENSES BY DEPARTMENT

SELECT
    d.department_name,
    SUM(e.expense_amount) AS total_expenses
FROM expenses e
JOIN departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY total_expenses DESC;

-- 9. BUDGET VS ACTUAL ANALYSIS

WITH monthly_expenses AS (
    SELECT
        department_id,
        strftime('%Y-%m', expense_date) AS expense_month,
        SUM(expense_amount) AS actual_expense
    FROM expenses
    GROUP BY department_id, strftime('%Y-%m', expense_date)
)

SELECT
    d.department_name,
    b.budget_month,
    b.budget_amount,
    COALESCE(m.actual_expense, 0) AS actual_expense,

    b.budget_amount -
        COALESCE(m.actual_expense, 0) AS remaining_budget,

    ROUND(
        COALESCE(m.actual_expense, 0) * 100.0 /
        NULLIF(b.budget_amount, 0),
        2
    ) AS utilization_percentage,

    CASE
        WHEN COALESCE(m.actual_expense, 0) > b.budget_amount
            THEN 'OVER BUDGET'
        WHEN COALESCE(m.actual_expense, 0) = b.budget_amount
            THEN 'ON BUDGET'
        ELSE 'WITHIN BUDGET'
    END AS budget_status

FROM budgets b

JOIN departments d
    ON b.department_id = d.department_id

LEFT JOIN monthly_expenses m
    ON b.department_id = m.department_id
    AND b.budget_month = m.expense_month

ORDER BY b.budget_month, d.department_name;

-- 10. MONTHLY EXPENSE ANALYSIS

SELECT
    strftime('%Y-%m', expense_date) AS month,
    SUM(expense_amount) AS monthly_expenses
FROM expenses
GROUP BY strftime('%Y-%m', expense_date)
ORDER BY month;

-- 11. EXPENSE CATEGORY ANALYSIS

SELECT
    expense_category,
    SUM(expense_amount) AS total_expense
FROM expenses
GROUP BY expense_category
ORDER BY total_expense DESC;