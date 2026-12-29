-- PROJECT 12: CREDIT RISK & LOAN DEFAULT ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic banking data
-- Currency: INR
-- Purpose: Educational credit risk analytics

PRAGMA foreign_keys = ON;

-- 1. CREATE CUSTOMERS TABLE

CREATE TABLE IF NOT EXISTS risk_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    customer_segment TEXT NOT NULL,
    city TEXT NOT NULL
);

-- 2. CREATE LOANS TABLE

CREATE TABLE IF NOT EXISTS risk_loans (
    loan_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    loan_type TEXT NOT NULL,
    original_amount INTEGER NOT NULL
        CHECK (original_amount > 0),
    annual_interest_rate REAL NOT NULL,
    FOREIGN KEY (customer_id)
        REFERENCES risk_customers(customer_id)
);

-- 3. CREATE MONTHLY CREDIT RISK SNAPSHOTS

CREATE TABLE IF NOT EXISTS credit_risk_snapshots (
    snapshot_id INTEGER PRIMARY KEY,
    loan_id INTEGER NOT NULL,
    reporting_date TEXT NOT NULL,
    outstanding_balance INTEGER NOT NULL
        CHECK (outstanding_balance >= 0),
    overdue_amount INTEGER NOT NULL
        CHECK (overdue_amount >= 0),
    days_past_due INTEGER NOT NULL
        CHECK (days_past_due >= 0),
    FOREIGN KEY (loan_id)
        REFERENCES risk_loans(loan_id),
    UNIQUE (loan_id, reporting_date)
);

-- 4. INSERT SYNTHETIC CUSTOMERS

INSERT OR IGNORE INTO risk_customers VALUES
(1, 'Customer A', 'Retail', 'Mumbai'),
(2, 'Customer B', 'Premium', 'Ahmedabad'),
(3, 'Customer C', 'Retail', 'Pune'),
(4, 'Customer D', 'Premium', 'Delhi'),
(5, 'Customer E', 'Corporate', 'Surat'),
(6, 'Customer F', 'Retail', 'Bengaluru'),
(7, 'Customer G', 'Corporate', 'Hyderabad'),
(8, 'Customer H', 'Retail', 'Chennai');

-- 5. INSERT LOAN RECORDS

INSERT OR IGNORE INTO risk_loans VALUES
(101, 1, 'Home Loan', 2500000, 8.5),
(102, 2, 'Personal Loan', 500000, 12.0),
(103, 3, 'Vehicle Loan', 800000, 9.5),
(104, 4, 'Home Loan', 4000000, 8.2),
(105, 5, 'Business Loan', 3000000, 11.0),
(106, 6, 'Personal Loan', 300000, 13.5),
(107, 7, 'Business Loan', 5000000, 10.5),
(108, 8, 'Vehicle Loan', 600000, 9.8);

-- 6. INSERT MONTHLY RISK SNAPSHOTS

INSERT OR IGNORE INTO credit_risk_snapshots VALUES
(1, 101, '2026-01-31', 2300000, 0, 0),
(2, 102, '2026-01-31', 400000, 5000, 10),
(3, 103, '2026-01-31', 700000, 15000, 30),
(4, 104, '2026-01-31', 3800000, 0, 0),
(5, 105, '2026-01-31', 2800000, 50000, 45),
(6, 106, '2026-01-31', 220000, 20000, 60),
(7, 107, '2026-01-31', 4500000, 0, 0),
(8, 108, '2026-01-31', 500000, 0, 0),

(9, 101, '2026-02-28', 2250000, 0, 0),
(10, 102, '2026-02-28', 380000, 10000, 25),
(11, 103, '2026-02-28', 680000, 30000, 58),
(12, 104, '2026-02-28', 3700000, 0, 0),
(13, 105, '2026-02-28', 2780000, 75000, 73),
(14, 106, '2026-02-28', 215000, 30000, 88),
(15, 107, '2026-02-28', 4400000, 0, 0),
(16, 108, '2026-02-28', 480000, 0, 0),

(17, 101, '2026-03-31', 2200000, 0, 0),
(18, 102, '2026-03-31', 350000, 0, 0),
(19, 103, '2026-03-31', 650000, 45000, 89),
(20, 104, '2026-03-31', 3600000, 0, 0),
(21, 105, '2026-03-31', 2750000, 100000, 104),
(22, 106, '2026-03-31', 210000, 40000, 119),
(23, 107, '2026-03-31', 4300000, 0, 0),
(24, 108, '2026-03-31', 460000, 10000, 15);

-- 7. CREATE CREDIT RISK CLASSIFICATION VIEW

CREATE VIEW IF NOT EXISTS credit_risk_view AS

SELECT
    s.loan_id,
    c.customer_name,
    c.customer_segment,
    l.loan_type,
    s.reporting_date,
    s.outstanding_balance,
    s.overdue_amount,
    s.days_past_due,
    CASE
        WHEN s.days_past_due >= 90
            THEN '90+ DPD'
        WHEN s.days_past_due >= 60
            THEN '60-89 DPD'
        WHEN s.days_past_due >= 30
            THEN '30-59 DPD'
        WHEN s.days_past_due > 0
            THEN '1-29 DPD'
        ELSE 'CURRENT'
    END AS delinquency_bucket

FROM credit_risk_snapshots s

JOIN risk_loans l
    ON s.loan_id = l.loan_id

JOIN risk_customers c
    ON l.customer_id = c.customer_id;

-- 8. MONTHLY CREDIT PORTFOLIO SUMMARY

SELECT
    reporting_date,
    COUNT(*) AS total_loans,
    SUM(outstanding_balance) AS total_exposure,
    SUM(overdue_amount) AS total_overdue,
    ROUND(AVG(days_past_due), 2) AS average_dpd
FROM credit_risk_view
GROUP BY reporting_date
ORDER BY reporting_date;

-- 9. DELINQUENCY BUCKET ANALYSIS

SELECT
    reporting_date,
    delinquency_bucket,
    COUNT(*) AS loan_count,
    SUM(outstanding_balance) AS outstanding_exposure,
    SUM(overdue_amount) AS total_overdue
FROM credit_risk_view
GROUP BY reporting_date, delinquency_bucket
ORDER BY reporting_date, delinquency_bucket;

-- 10. ILLUSTRATIVE DEFAULT RATE

SELECT
    reporting_date,
    COUNT(*) AS total_loans,

    SUM(CASE
        WHEN days_past_due >= 90
        THEN 1 ELSE 0
    END) AS default_indicator_count,

    ROUND(
        SUM(CASE
            WHEN days_past_due >= 90
            THEN 1 ELSE 0
        END) * 100.0 / NULLIF(COUNT(*), 0),
        2
    ) AS default_indicator_rate_percentage

FROM credit_risk_view
GROUP BY reporting_date
ORDER BY reporting_date;

-- 11. PORTFOLIO AT RISK (PAR 30)

SELECT
    reporting_date,
    SUM(outstanding_balance) AS total_exposure,

    SUM(CASE
        WHEN days_past_due >= 30
        THEN outstanding_balance ELSE 0
    END) AS portfolio_at_risk_30,

    ROUND(
        SUM(CASE
            WHEN days_past_due >= 30
            THEN outstanding_balance ELSE 0
        END) * 100.0 /
        NULLIF(SUM(outstanding_balance), 0),
        2
    ) AS par_30_percentage

FROM credit_risk_view
GROUP BY reporting_date
ORDER BY reporting_date;

-- 12. ILLUSTRATIVE NON-PERFORMING LOAN RATIO

SELECT
    reporting_date,

    SUM(CASE
        WHEN days_past_due >= 90
        THEN outstanding_balance ELSE 0
    END) AS npl_indicator_exposure,

    ROUND(
        SUM(CASE
            WHEN days_past_due >= 90
            THEN outstanding_balance ELSE 0
        END) * 100.0 /
        NULLIF(SUM(outstanding_balance), 0),
        2
    ) AS npl_indicator_ratio_percentage

FROM credit_risk_view
GROUP BY reporting_date
ORDER BY reporting_date;

-- 13. LOAN PRODUCT RISK ANALYSIS

SELECT
    loan_type,
    COUNT(*) AS total_loans,
    SUM(outstanding_balance) AS total_exposure,
    SUM(overdue_amount) AS overdue_amount,

    SUM(CASE
        WHEN days_past_due >= 90
        THEN outstanding_balance ELSE 0
    END) AS high_delinquency_exposure

FROM credit_risk_view

WHERE reporting_date = '2026-03-31'

GROUP BY loan_type
ORDER BY high_delinquency_exposure DESC;

-- 14. CREDIT RISK MIGRATION ANALYSIS

WITH risk_migration AS (
    SELECT
        loan_id,
        reporting_date,
        days_past_due,
        delinquency_bucket,

        LAG(days_past_due) OVER (
            PARTITION BY loan_id
            ORDER BY reporting_date
        ) AS previous_dpd,

        LAG(delinquency_bucket) OVER (
            PARTITION BY loan_id
            ORDER BY reporting_date
        ) AS previous_bucket

    FROM credit_risk_view
)

SELECT
    loan_id,
    reporting_date,
    previous_dpd,
    days_past_due,
    previous_bucket,
    delinquency_bucket,

    CASE
        WHEN previous_dpd IS NULL
            THEN 'INITIAL SNAPSHOT'
        WHEN days_past_due > previous_dpd
            THEN 'DETERIORATED'
        WHEN days_past_due < previous_dpd
            THEN 'IMPROVED'
        ELSE 'UNCHANGED'
    END AS dpd_movement

FROM risk_migration

ORDER BY loan_id, reporting_date;

-- 15. EDUCATIONAL EXPECTED CREDIT LOSS MODEL
-- ECL = EAD x PD x LGD
-- Assumptions are illustrative, not calibrated.

WITH risk_parameters AS (
    SELECT
        loan_id,
        loan_type,
        outstanding_balance AS ead,

        CASE
            WHEN days_past_due >= 90 THEN 1.00
            WHEN days_past_due >= 60 THEN 0.30
            WHEN days_past_due >= 30 THEN 0.15
            WHEN days_past_due > 0 THEN 0.05
            ELSE 0.01
        END AS pd,

        0.45 AS lgd

    FROM credit_risk_view

    WHERE reporting_date = '2026-03-31'
)

SELECT
    loan_id,
    loan_type,
    ead,
    pd,
    lgd,
    ROUND(ead * pd * lgd, 2)
        AS illustrative_expected_credit_loss

FROM risk_parameters

ORDER BY illustrative_expected_credit_loss DESC;

-- 16. HIGH-DELINQUENCY LOAN REPORT

SELECT
    loan_id,
    customer_name,
    loan_type,
    outstanding_balance,
    overdue_amount,
    days_past_due,
    delinquency_bucket

FROM credit_risk_view

WHERE reporting_date = '2026-03-31'
  AND days_past_due >= 90

ORDER BY days_past_due DESC;

-- 17. FINAL CREDIT RISK PORTFOLIO SUMMARY

SELECT
    COUNT(*) AS total_loans,
    SUM(outstanding_balance) AS total_exposure,
    SUM(overdue_amount) AS total_overdue,

    SUM(CASE
        WHEN days_past_due >= 30
        THEN 1 ELSE 0
    END) AS loans_30_plus_dpd,

    SUM(CASE
        WHEN days_past_due >= 90
        THEN 1 ELSE 0
    END) AS loans_90_plus_dpd

FROM credit_risk_view

WHERE reporting_date = '2026-03-31';

-- 18. DATA VALIDATION

SELECT
    COUNT(*) AS total_snapshots,
    COUNT(DISTINCT loan_id) AS unique_loans,
    COUNT(DISTINCT reporting_date) AS reporting_periods
FROM credit_risk_snapshots;

PRAGMA foreign_key_check;