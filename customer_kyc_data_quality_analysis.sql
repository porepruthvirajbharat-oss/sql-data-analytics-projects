-- =====================================================
-- PROJECT 14: CUSTOMER KYC AND DATA QUALITY ANALYSIS
-- Database: SQLite
-- Domain: Banking and Financial Services
-- Dataset: Synthetic Customer Records
-- =====================================================

PRAGMA foreign_keys = ON;

-- 1. Create Branch Master Table

CREATE TABLE IF NOT EXISTS kyc_branches (
    branch_id INTEGER PRIMARY KEY,
    branch_name TEXT NOT NULL,
    city TEXT NOT NULL
);

-- 2. Create Customer Master Table

CREATE TABLE IF NOT EXISTS kyc_customers (
    customer_id INTEGER PRIMARY KEY,
    customer_name TEXT NOT NULL,
    email TEXT,
    mobile TEXT,
    address TEXT,
    document_type TEXT,
    document_number TEXT,
    document_expiry TEXT,
    kyc_status TEXT NOT NULL
        CHECK (kyc_status IN (
            'Verified', 'Pending', 'Expired'
        )),
    risk_category TEXT NOT NULL
        CHECK (risk_category IN (
            'Low', 'Medium', 'High'
        )),
    branch_id INTEGER NOT NULL,
    onboarding_date TEXT NOT NULL,
    FOREIGN KEY (branch_id)
        REFERENCES kyc_branches(branch_id)
);

-- 3. Create KYC Remediation Table

CREATE TABLE IF NOT EXISTS kyc_remediation (
    case_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    issue_type TEXT NOT NULL,
    opened_date TEXT NOT NULL,
    due_date TEXT NOT NULL,
    case_status TEXT NOT NULL
        CHECK (case_status IN (
            'Open', 'In Progress', 'Closed'
        )),
    FOREIGN KEY (customer_id)
        REFERENCES kyc_customers(customer_id)
);

-- 4. Insert Branch Records

INSERT OR IGNORE INTO kyc_branches VALUES
(1, 'Mumbai Branch', 'Mumbai'),
(2, 'Pune Branch', 'Pune'),
(3, 'Ahmedabad Branch', 'Ahmedabad'),
(4, 'Bengaluru Branch', 'Bengaluru');

-- 5. Insert Synthetic Customer Records

INSERT OR IGNORE INTO kyc_customers VALUES

(101, 'Customer A', 'a@example.com',
'9000000001', 'Mumbai',
'Passport', 'DEMO001', '2030-05-15',
'Verified', 'Low', 1, '2025-01-10'),

(102, 'Customer B', NULL,
'9000000002', 'Mumbai',
'Passport', 'DEMO002', '2029-06-20',
'Pending', 'Medium', 1, '2025-02-15'),

(103, 'Customer C', 'c@example.com',
'12345', 'Pune',
'Passport', 'DEMO003', '2025-02-10',
'Expired', 'High', 2, '2025-03-01'),

(104, 'Customer D', 'invalidemail',
'9000000004', 'Pune',
'Passport', 'DEMO004', '2030-08-20',
'Pending', 'Medium', 2, '2025-04-05'),

(105, 'Customer E', 'e@example.com',
'9000000005', NULL,
'Passport', 'DEMO005', '2029-09-12',
'Verified', 'Low', 3, '2025-05-10'),

(106, 'Customer F', 'f@example.com',
'9000000006', 'Ahmedabad',
NULL, NULL, NULL,
'Pending', 'High', 3, '2025-06-12'),

(107, 'Customer G', 'g@example.com',
'9000000007', 'Bengaluru',
'Passport', 'DEMO007', '2031-01-15',
'Verified', 'Low', 4, '2025-07-18'),

(108, 'Customer H', 'h@example.com',
NULL, 'Bengaluru',
'Passport', 'DEMO008', '2030-02-28',
'Pending', 'Medium', 4, '2025-08-20'),

(109, 'Customer I', 'i@example.com',
'9000000009', 'Mumbai',
'Passport', 'DEMO009', '2025-11-30',
'Expired', 'High', 1, '2025-09-25'),

(110, 'Customer J', 'j@example.com',
'9000000010', 'Pune',
'Passport', 'DEMO010', '2032-03-10',
'Verified', 'Low', 2, '2025-10-10'),

(111, ' Customer A ', ' A@EXAMPLE.COM ',
'9000000001', 'Mumbai',
'Passport', 'DEMO001', '2030-05-15',
'Verified', 'Low', 1, '2025-11-15'),

(112, 'Customer L', 'l@example.com',
'9000000012', '',
'Passport', 'DEMO012', '2031-06-15',
'Verified', 'Medium', 4, '2025-12-20');

-- 6. Insert KYC Remediation Cases

INSERT OR IGNORE INTO kyc_remediation VALUES
(1, 102, 'Missing Email',
'2026-01-01', '2026-01-15', 'Open'),

(2, 103, 'Expired Document',
'2026-01-05', '2026-01-20', 'In Progress'),

(3, 104, 'Invalid Email',
'2026-02-01', '2026-02-15', 'Open'),

(4, 106, 'Missing Identity Document',
'2026-02-10', '2026-02-25', 'In Progress'),

(5, 108, 'Missing Mobile',
'2026-03-01', '2026-03-15', 'Open'),

(6, 109, 'Expired Document',
'2026-03-05', '2026-03-20', 'Open');

-- 7. Create Indexes

CREATE INDEX IF NOT EXISTS idx_kyc_status
ON kyc_customers(kyc_status);

CREATE INDEX IF NOT EXISTS idx_kyc_branch
ON kyc_customers(branch_id);

CREATE INDEX IF NOT EXISTS idx_kyc_document
ON kyc_customers(document_number);

CREATE INDEX IF NOT EXISTS idx_kyc_risk
ON kyc_customers(risk_category);

CREATE INDEX IF NOT EXISTS idx_remediation_customer
ON kyc_remediation(customer_id);

-- 8. Display Customer Records

SELECT *
FROM kyc_customers;

-- 9. Customer KYC Status Analysis

SELECT
    kyc_status,
    COUNT(*) AS total_customers
FROM kyc_customers
GROUP BY kyc_status
ORDER BY total_customers DESC;

-- 10. Customer Risk Category Analysis

SELECT
    risk_category,
    COUNT(*) AS total_customers
FROM kyc_customers
GROUP BY risk_category
ORDER BY total_customers DESC;

-- 11. Missing Customer Information

SELECT
    customer_id,
    customer_name,
    email,
    mobile,
    address
FROM kyc_customers
WHERE NULLIF(TRIM(email), '') IS NULL
   OR NULLIF(TRIM(mobile), '') IS NULL
   OR NULLIF(TRIM(address), '') IS NULL;

-- 12. Invalid Email Detection
-- Simplified format validation for demonstration.

SELECT
    customer_id,
    customer_name,
    email
FROM kyc_customers
WHERE NULLIF(TRIM(email), '') IS NOT NULL
AND (
    TRIM(email) NOT LIKE '_%@_%._%'
    OR TRIM(email) LIKE '% %'
    OR LENGTH(email) -
       LENGTH(REPLACE(email, '@', '')) <> 1
);

-- 13. Invalid Mobile Number Detection
-- Assumes a 10-digit local mobile format.

SELECT
    customer_id,
    customer_name,
    mobile
FROM kyc_customers
WHERE NULLIF(TRIM(mobile), '') IS NOT NULL
AND (
    LENGTH(TRIM(mobile)) <> 10
    OR TRIM(mobile) GLOB '*[^0-9]*'
);

-- 14. Duplicate Email Detection

SELECT
    LOWER(TRIM(email)) AS normalized_email,
    COUNT(*) AS duplicate_count
FROM kyc_customers
WHERE NULLIF(TRIM(email), '') IS NOT NULL
GROUP BY LOWER(TRIM(email))
HAVING COUNT(*) > 1;

-- 15. Duplicate Mobile Detection

SELECT
    TRIM(mobile) AS normalized_mobile,
    COUNT(*) AS duplicate_count
FROM kyc_customers
WHERE NULLIF(TRIM(mobile), '') IS NOT NULL
GROUP BY TRIM(mobile)
HAVING COUNT(*) > 1;

-- 16. Duplicate Identity Document Detection

SELECT
    UPPER(TRIM(document_number)) AS document_number,
    COUNT(*) AS duplicate_count
FROM kyc_customers
WHERE NULLIF(TRIM(document_number), '') IS NOT NULL
GROUP BY UPPER(TRIM(document_number))
HAVING COUNT(*) > 1;

-- 17. Identify Potential Duplicate Records
-- Retain the lowest customer ID as the reference.

WITH ranked_customers AS (
    SELECT
        customer_id,
        TRIM(customer_name) AS customer_name,
        LOWER(TRIM(email)) AS normalized_email,
        ROW_NUMBER() OVER (
            PARTITION BY LOWER(TRIM(email))
            ORDER BY customer_id
        ) AS record_rank
    FROM kyc_customers
    WHERE NULLIF(TRIM(email), '') IS NOT NULL
)
SELECT *
FROM ranked_customers
WHERE record_rank > 1;

-- 18. Missing Identity Documents

SELECT
    customer_id,
    customer_name,
    document_type,
    document_number,
    document_expiry
FROM kyc_customers
WHERE NULLIF(TRIM(document_type), '') IS NULL
   OR NULLIF(TRIM(document_number), '') IS NULL
   OR NULLIF(TRIM(document_expiry), '') IS NULL;

-- 19. Expired Identity Document Analysis
-- Fixed reporting date ensures reproducible results.

SELECT
    customer_id,
    customer_name,
    document_number,
    document_expiry,
    CAST(
        JULIANDAY('2026-03-31')
        - JULIANDAY(document_expiry)
        AS INTEGER
    ) AS days_expired
FROM kyc_customers
WHERE DATE(document_expiry) < DATE('2026-03-31')
ORDER BY days_expired DESC;

-- 20. Pending KYC Review

SELECT
    customer_id,
    customer_name,
    risk_category,
    branch_id,
    onboarding_date
FROM kyc_customers
WHERE kyc_status = 'Pending'
ORDER BY
    CASE risk_category
        WHEN 'High' THEN 1
        WHEN 'Medium' THEN 2
        ELSE 3
    END;

-- 21. Branch-Wise KYC Analysis

SELECT
    b.branch_name,
    COUNT(c.customer_id) AS total_customers,
    SUM(
        CASE WHEN c.kyc_status = 'Verified'
        THEN 1 ELSE 0 END
    ) AS verified_customers,
    SUM(
        CASE WHEN c.kyc_status = 'Pending'
        THEN 1 ELSE 0 END
    ) AS pending_customers,
    SUM(
        CASE WHEN c.kyc_status = 'Expired'
        THEN 1 ELSE 0 END
    ) AS expired_customers,
    ROUND(
        100.0 * SUM(
            CASE WHEN c.kyc_status = 'Verified'
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(c.customer_id), 0),
        2
    ) AS verification_rate
FROM kyc_branches b
LEFT JOIN kyc_customers c
    ON b.branch_id = c.branch_id
GROUP BY b.branch_id, b.branch_name
ORDER BY verification_rate DESC;

-- 22. Create Data Completeness View

CREATE VIEW IF NOT EXISTS kyc_data_quality_scores AS
SELECT
    customer_id,
    TRIM(customer_name) AS customer_name,
    kyc_status,
    risk_category,
    ROUND(
        100.0 * (
            CASE WHEN NULLIF(TRIM(email), '')
                IS NOT NULL THEN 1 ELSE 0 END
            +
            CASE WHEN NULLIF(TRIM(mobile), '')
                IS NOT NULL THEN 1 ELSE 0 END
            +
            CASE WHEN NULLIF(TRIM(address), '')
                IS NOT NULL THEN 1 ELSE 0 END
            +
            CASE WHEN NULLIF(TRIM(document_type), '')
                IS NOT NULL THEN 1 ELSE 0 END
            +
            CASE WHEN NULLIF(TRIM(document_number), '')
                IS NOT NULL THEN 1 ELSE 0 END
            +
            CASE WHEN NULLIF(TRIM(document_expiry), '')
                IS NOT NULL THEN 1 ELSE 0 END
        ) / 6.0,
        2
    ) AS completeness_score
FROM kyc_customers;

-- 23. Display Customer Completeness Scores
-- Completeness measures presence, not validity.

SELECT *
FROM kyc_data_quality_scores
ORDER BY completeness_score, customer_id;

-- 24. Classify Data Completeness

SELECT
    customer_id,
    customer_name,
    completeness_score,
    CASE
        WHEN completeness_score = 100
            THEN 'Complete'
        WHEN completeness_score >= 80
            THEN 'Partially Complete'
        ELSE 'Incomplete'
    END AS data_quality_category
FROM kyc_data_quality_scores
ORDER BY completeness_score;

-- 25. Create KYC Exception Reporting View

CREATE VIEW IF NOT EXISTS kyc_exceptions AS

SELECT
    customer_id,
    'MISSING EMAIL' AS issue_type
FROM kyc_customers
WHERE NULLIF(TRIM(email), '') IS NULL

UNION ALL

SELECT
    customer_id,
    'MISSING MOBILE'
FROM kyc_customers
WHERE NULLIF(TRIM(mobile), '') IS NULL

UNION ALL

SELECT
    customer_id,
    'MISSING ADDRESS'
FROM kyc_customers
WHERE NULLIF(TRIM(address), '') IS NULL

UNION ALL

SELECT
    customer_id,
    'INVALID EMAIL'
FROM kyc_customers
WHERE NULLIF(TRIM(email), '') IS NOT NULL
AND (
    TRIM(email) NOT LIKE '_%@_%._%'
    OR TRIM(email) LIKE '% %'
    OR LENGTH(email) -
       LENGTH(REPLACE(email, '@', '')) <> 1
)

UNION ALL

SELECT
    customer_id,
    'INVALID MOBILE'
FROM kyc_customers
WHERE NULLIF(TRIM(mobile), '') IS NOT NULL
AND (
    LENGTH(TRIM(mobile)) <> 10
    OR TRIM(mobile) GLOB '*[^0-9]*'
)

UNION ALL

SELECT
    customer_id,
    'MISSING IDENTITY DOCUMENT'
FROM kyc_customers
WHERE NULLIF(TRIM(document_type), '') IS NULL
   OR NULLIF(TRIM(document_number), '') IS NULL
   OR NULLIF(TRIM(document_expiry), '') IS NULL

UNION ALL

SELECT
    customer_id,
    'EXPIRED DOCUMENT'
FROM kyc_customers
WHERE DATE(document_expiry) < DATE('2026-03-31')

UNION ALL

SELECT
    customer_id,
    'KYC NOT VERIFIED'
FROM kyc_customers
WHERE kyc_status <> 'Verified'

UNION ALL

SELECT
    customer_id,
    'POTENTIAL DUPLICATE DOCUMENT'
FROM kyc_customers
WHERE UPPER(TRIM(document_number)) IN (
    SELECT UPPER(TRIM(document_number))
    FROM kyc_customers
    WHERE NULLIF(TRIM(document_number), '') IS NOT NULL
    GROUP BY UPPER(TRIM(document_number))
    HAVING COUNT(*) > 1
);

-- 26. Display Data Quality Exceptions

SELECT
    e.customer_id,
    TRIM(c.customer_name) AS customer_name,
    e.issue_type,
    c.risk_category
FROM kyc_exceptions e
INNER JOIN kyc_customers c
    ON e.customer_id = c.customer_id
ORDER BY e.customer_id, e.issue_type;

-- 27. Exception Category Summary

SELECT
    issue_type,
    COUNT(*) AS total_exceptions
FROM kyc_exceptions
GROUP BY issue_type
ORDER BY total_exceptions DESC, issue_type;

-- 28. KYC Remediation Status Analysis

SELECT
    case_status,
    COUNT(*) AS total_cases
FROM kyc_remediation
GROUP BY case_status;

-- 29. Overdue Remediation Cases

SELECT
    r.case_id,
    r.customer_id,
    TRIM(c.customer_name) AS customer_name,
    r.issue_type,
    r.due_date,
    r.case_status,
    CAST(
        JULIANDAY('2026-03-31')
        - JULIANDAY(r.due_date)
        AS INTEGER
    ) AS overdue_days
FROM kyc_remediation r
INNER JOIN kyc_customers c
    ON r.customer_id = c.customer_id
WHERE r.case_status <> 'Closed'
AND DATE(r.due_date) < DATE('2026-03-31')
ORDER BY overdue_days DESC;

-- 30. Management Summary Report

SELECT
    COUNT(*) AS total_customer_records,

    SUM(
        CASE WHEN kyc_status = 'Verified'
        THEN 1 ELSE 0 END
    ) AS verified_customers,

    SUM(
        CASE WHEN kyc_status = 'Pending'
        THEN 1 ELSE 0 END
    ) AS pending_customers,

    SUM(
        CASE WHEN kyc_status = 'Expired'
        THEN 1 ELSE 0 END
    ) AS expired_customers,

    SUM(
        CASE WHEN risk_category = 'High'
        THEN 1 ELSE 0 END
    ) AS high_risk_customers,

    ROUND(
        100.0 * SUM(
            CASE WHEN kyc_status = 'Verified'
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS kyc_verification_rate

FROM kyc_customers;

-- 31. Final Data Validation

SELECT
    (SELECT COUNT(*) FROM kyc_branches)
        AS total_branches,

    (SELECT COUNT(*) FROM kyc_customers)
        AS total_customers,

    (SELECT COUNT(*) FROM kyc_remediation)
        AS remediation_cases,

    (SELECT COUNT(*) FROM kyc_exceptions)
        AS total_exceptions,

    (SELECT COUNT(DISTINCT customer_id)
        FROM kyc_exceptions)
        AS records_with_exceptions;

-- 32. Database Integrity Validation

PRAGMA foreign_key_check;

-- END OF PROJECT 14