-- PROJECT 7: LOAN PORTFOLIO & CREDIT RISK ANALYSIS
-- Synthetic banking data for educational purposes
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS

CREATE TABLE IF NOT EXISTS loan_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    city TEXT NOT NULL,
    customer_segment TEXT NOT NULL
);

-- 2. CREATE LOANS

CREATE TABLE IF NOT EXISTS loans (
    loan_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    loan_type TEXT NOT NULL,
    original_amount REAL NOT NULL CHECK(original_amount > 0),
    outstanding_balance REAL NOT NULL CHECK(outstanding_balance >= 0),
    annual_interest_rate REAL NOT NULL,
    loan_status TEXT NOT NULL,
    FOREIGN KEY(customer_id) REFERENCES loan_customers(customer_id)
);

-- 3. CREATE INSTALLMENTS

CREATE TABLE IF NOT EXISTS loan_installments (
    installment_id INTEGER PRIMARY KEY,
    loan_id INTEGER NOT NULL,
    due_date TEXT NOT NULL,
    installment_amount REAL NOT NULL,
    amount_paid REAL NOT NULL DEFAULT 0,
    payment_date TEXT,
    FOREIGN KEY(loan_id) REFERENCES loans(loan_id)
);

-- 4. CREATE REPAYMENTS

CREATE TABLE IF NOT EXISTS loan_repayments (
    repayment_id INTEGER PRIMARY KEY,
    loan_id INTEGER NOT NULL,
    repayment_date TEXT NOT NULL,
    repayment_amount REAL NOT NULL,
    FOREIGN KEY(loan_id) REFERENCES loans(loan_id)
);

-- 5. INSERT CUSTOMERS

INSERT OR IGNORE INTO loan_customers VALUES
(1, 'Aarav Sharma', 'Mumbai', 'Retail'),
(2, 'Priya Mehta', 'Ahmedabad', 'Premium'),
(3, 'Rohan Patel', 'Pune', 'Retail'),
(4, 'Neha Shah', 'Mumbai', 'Premium'),
(5, 'Karan Desai', 'Surat', 'Corporate'),
(6, 'Ananya Rao', 'Bengaluru', 'Retail');

-- 6. INSERT LOANS

INSERT OR IGNORE INTO loans VALUES
(101, 1, 'Home Loan', 2500000, 2200000, 8.5, 'Active'),
(102, 2, 'Personal Loan', 500000, 350000, 12.0, 'Active'),
(103, 3, 'Vehicle Loan', 800000, 620000, 9.5, 'Active'),
(104, 4, 'Home Loan', 4000000, 3600000, 8.2, 'Active'),
(105, 5, 'Business Loan', 3000000, 2750000, 11.0, 'Active'),
(106, 6, 'Personal Loan', 300000, 180000, 13.5, 'Active');

-- 7. INSERT INSTALLMENTS

INSERT OR IGNORE INTO loan_installments VALUES
(1, 101, '2026-01-10', 25000, 25000, '2026-01-10'),
(2, 101, '2026-02-10', 25000, 25000, '2026-02-12'),
(3, 102, '2026-01-15', 15000, 15000, '2026-01-15'),
(4, 102, '2026-02-15', 15000, 5000, '2026-02-20'),
(5, 103, '2026-01-20', 18000, 18000, '2026-01-20'),
(6, 103, '2026-02-20', 18000, 0, NULL),
(7, 104, '2026-01-12', 40000, 40000, '2026-01-12'),
(8, 104, '2026-02-12', 40000, 40000, '2026-02-12'),
(9, 105, '2026-01-25', 50000, 50000, '2026-01-25'),
(10, 105, '2026-02-25', 50000, 20000, '2026-03-05'),
(11, 106, '2026-01-18', 12000, 12000, '2026-01-18'),
(12, 106, '2026-02-18', 12000, 0, NULL);

-- 8. INSERT REPAYMENTS

INSERT OR IGNORE INTO loan_repayments VALUES
(1, 101, '2026-01-10', 25000),
(2, 101, '2026-02-12', 25000),
(3, 102, '2026-01-15', 15000),
(4, 102, '2026-02-20', 5000),
(5, 103, '2026-01-20', 18000),
(6, 104, '2026-01-12', 40000),
(7, 104, '2026-02-12', 40000),
(8, 105, '2026-01-25', 50000),
(9, 105, '2026-03-05', 20000),
(10, 106, '2026-01-18', 12000);

-- 9. LOAN PORTFOLIO SUMMARY

SELECT
    COUNT(*) AS total_loans,
    SUM(original_amount) AS total_disbursed,
    SUM(outstanding_balance) AS total_outstanding,
    ROUND(
        SUM(outstanding_balance) * 100.0 /
        SUM(original_amount), 2
    ) AS outstanding_percentage
FROM loans;

-- 10. LOAN TYPE ANALYSIS

SELECT
    loan_type,
    COUNT(*) AS loan_count,
    SUM(original_amount) AS total_disbursed,
    SUM(outstanding_balance) AS total_outstanding
FROM loans
GROUP BY loan_type
ORDER BY total_outstanding DESC;

-- 11. CUSTOMER LOAN SUMMARY

SELECT
    c.customer_name,
    c.customer_segment,
    l.loan_type,
    l.original_amount,
    l.outstanding_balance,
    l.annual_interest_rate
FROM loans l
JOIN loan_customers c
    ON l.customer_id = c.customer_id
ORDER BY l.outstanding_balance DESC;

-- 12. INSTALLMENT PAYMENT STATUS

SELECT
    installment_id,
    loan_id,
    due_date,
    installment_amount,
    amount_paid,
    installment_amount - amount_paid AS unpaid_amount,
    CASE
        WHEN amount_paid >= installment_amount THEN 'PAID'
        WHEN amount_paid > 0 THEN 'PARTIALLY PAID'
        ELSE 'UNPAID'
    END AS payment_status
FROM loan_installments
ORDER BY loan_id, due_date;

-- 13. OVERDUE INSTALLMENTS
-- Fixed reporting date ensures reproducible results

SELECT
    loan_id,
    installment_id,
    due_date,
    installment_amount - amount_paid AS overdue_amount,
    CAST(
        julianday('2026-03-31') - julianday(due_date)
        AS INTEGER
    ) AS days_past_due
FROM loan_installments
WHERE due_date < '2026-03-31'
  AND amount_paid < installment_amount
ORDER BY days_past_due DESC;

-- 14. LOAN DELINQUENCY SUMMARY

WITH overdue AS (
    SELECT
        loan_id,
        SUM(installment_amount - amount_paid) AS overdue_amount,
        MAX(
            CAST(
                julianday('2026-03-31') - julianday(due_date)
                AS INTEGER
            )
        ) AS max_days_past_due
    FROM loan_installments
    WHERE due_date < '2026-03-31'
      AND amount_paid < installment_amount
    GROUP BY loan_id
)

SELECT
    l.loan_id,
    l.loan_type,
    l.outstanding_balance,
    COALESCE(o.overdue_amount, 0) AS overdue_amount,
    COALESCE(o.max_days_past_due, 0) AS days_past_due,
    CASE
        WHEN COALESCE(o.max_days_past_due, 0) >= 90
            THEN '90+ DPD'
        WHEN COALESCE(o.max_days_past_due, 0) >= 60
            THEN '60-89 DPD'
        WHEN COALESCE(o.max_days_past_due, 0) >= 30
            THEN '30-59 DPD'
        WHEN COALESCE(o.max_days_past_due, 0) > 0
            THEN '1-29 DPD'
        ELSE 'CURRENT'
    END AS delinquency_bucket
FROM loans l
LEFT JOIN overdue o
    ON l.loan_id = o.loan_id
ORDER BY days_past_due DESC;

-- 15. REPAYMENT ANALYSIS

SELECT
    loan_id,
    COUNT(*) AS repayment_count,
    SUM(repayment_amount) AS total_repaid
FROM loan_repayments
GROUP BY loan_id
ORDER BY total_repaid DESC;

-- 16. MONTHLY REPAYMENT TRENDS

SELECT
    strftime('%Y-%m', repayment_date) AS month,
    COUNT(*) AS repayment_count,
    SUM(repayment_amount) AS total_repayments
FROM loan_repayments
GROUP BY strftime('%Y-%m', repayment_date)
ORDER BY month;

-- 17. PORTFOLIO CONCENTRATION

SELECT
    loan_type,
    SUM(outstanding_balance) AS outstanding,
    ROUND(
        SUM(outstanding_balance) * 100.0 /
        (SELECT SUM(outstanding_balance) FROM loans),
        2
    ) AS portfolio_share_percentage
FROM loans
GROUP BY loan_type
ORDER BY portfolio_share_percentage DESC;

-- 18. LOAN SIZE RANKING

SELECT
    loan_id,
    loan_type,
    original_amount,
    DENSE_RANK() OVER (
        ORDER BY original_amount DESC
    ) AS loan_size_rank
FROM loans
ORDER BY loan_size_rank;

-- 19. ILLUSTRATIVE CREDIT RISK FLAGS

WITH overdue AS (
    SELECT
        loan_id,
        MAX(
            CAST(
                julianday('2026-03-31') - julianday(due_date)
                AS INTEGER
            )
        ) AS days_past_due
    FROM loan_installments
    WHERE due_date < '2026-03-31'
      AND amount_paid < installment_amount
    GROUP BY loan_id
)

SELECT
    l.loan_id,
    l.loan_type,
    l.outstanding_balance,
    COALESCE(o.days_past_due, 0) AS days_past_due,
    CASE
        WHEN COALESCE(o.days_past_due, 0) >= 60
            THEN 'HIGH REVIEW PRIORITY'
        WHEN COALESCE(o.days_past_due, 0) >= 30
            THEN 'MEDIUM REVIEW PRIORITY'
        ELSE 'LOW REVIEW PRIORITY'
    END AS review_flag
FROM loans l
LEFT JOIN overdue o
    ON l.loan_id = o.loan_id
ORDER BY days_past_due DESC;