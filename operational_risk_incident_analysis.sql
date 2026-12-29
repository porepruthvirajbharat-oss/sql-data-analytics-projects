-- =====================================================
-- PROJECT 15: OPERATIONAL RISK AND INCIDENT ANALYSIS
-- Database: SQLite
-- Domain: Banking, Cybersecurity and Enterprise Risk
-- Dataset: Synthetic Enterprise Records
-- Reporting Date: 31 March 2026
-- Currency: INR
-- =====================================================

PRAGMA foreign_keys = ON;

-- 1. Create Department Master Table

CREATE TABLE IF NOT EXISTS risk_departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

-- 2. Create Risk Register Table

CREATE TABLE IF NOT EXISTS risk_register (
    risk_id INTEGER PRIMARY KEY,
    department_id INTEGER NOT NULL,
    risk_name TEXT NOT NULL,
    risk_category TEXT NOT NULL,
    inherent_likelihood INTEGER NOT NULL
        CHECK (inherent_likelihood BETWEEN 1 AND 5),
    inherent_impact INTEGER NOT NULL
        CHECK (inherent_impact BETWEEN 1 AND 5),
    residual_likelihood INTEGER NOT NULL
        CHECK (residual_likelihood BETWEEN 1 AND 5),
    residual_impact INTEGER NOT NULL
        CHECK (residual_impact BETWEEN 1 AND 5),
    risk_status TEXT NOT NULL
        CHECK (risk_status IN (
            'Open', 'Mitigated', 'Accepted'
        )),
    FOREIGN KEY (department_id)
        REFERENCES risk_departments(department_id)
);

-- 3. Create Incident Management Table

CREATE TABLE IF NOT EXISTS risk_incidents (
    incident_id INTEGER PRIMARY KEY,
    risk_id INTEGER NOT NULL,
    incident_name TEXT NOT NULL,
    severity TEXT NOT NULL
        CHECK (severity IN (
            'Critical', 'High', 'Medium', 'Low'
        )),
    reported_at TEXT NOT NULL,
    resolved_at TEXT,
    financial_loss INTEGER NOT NULL
        CHECK (financial_loss >= 0),
    sla_hours INTEGER NOT NULL
        CHECK (sla_hours > 0),
    root_cause TEXT NOT NULL,
    incident_status TEXT NOT NULL
        CHECK (incident_status IN (
            'Open', 'In Progress', 'Resolved'
        )),
    CHECK (
        (incident_status = 'Resolved'
            AND resolved_at IS NOT NULL)
        OR
        (incident_status <> 'Resolved'
            AND resolved_at IS NULL)
    ),
    CHECK (
        resolved_at IS NULL
        OR resolved_at >= reported_at
    ),
    FOREIGN KEY (risk_id)
        REFERENCES risk_register(risk_id)
);

-- 4. Create Risk Controls Table

CREATE TABLE IF NOT EXISTS risk_controls (
    control_id INTEGER PRIMARY KEY,
    risk_id INTEGER NOT NULL,
    control_name TEXT NOT NULL,
    control_type TEXT NOT NULL
        CHECK (control_type IN (
            'Preventive', 'Detective', 'Corrective'
        )),
    effectiveness TEXT NOT NULL
        CHECK (effectiveness IN (
            'Effective',
            'Partially Effective',
            'Ineffective'
        )),
    last_review_date TEXT NOT NULL,
    FOREIGN KEY (risk_id)
        REFERENCES risk_register(risk_id)
);

-- 5. Create Corrective Action Table

CREATE TABLE IF NOT EXISTS risk_remediation (
    action_id INTEGER PRIMARY KEY,
    incident_id INTEGER NOT NULL,
    action_description TEXT NOT NULL,
    opened_date TEXT NOT NULL,
    due_date TEXT NOT NULL,
    completed_date TEXT,
    action_status TEXT NOT NULL
        CHECK (action_status IN (
            'Open', 'In Progress', 'Closed'
        )),
    CHECK (due_date >= opened_date),
    CHECK (
        (action_status = 'Closed'
            AND completed_date IS NOT NULL)
        OR
        (action_status <> 'Closed'
            AND completed_date IS NULL)
    ),
    CHECK (
        completed_date IS NULL
        OR completed_date >= opened_date
    ),
    FOREIGN KEY (incident_id)
        REFERENCES risk_incidents(incident_id)
);

-- 6. Insert Department Records

INSERT OR IGNORE INTO risk_departments VALUES
(1, 'Cybersecurity'),
(2, 'Information Technology'),
(3, 'Finance and Accounts'),
(4, 'Banking Operations'),
(5, 'Procurement and Vendor Management'),
(6, 'Compliance and Governance');

-- 7. Insert Risk Register Records

INSERT OR IGNORE INTO risk_register VALUES

(101, 1, 'Unauthorized System Access',
'Cybersecurity Risk', 5, 5, 3, 4, 'Open'),

(102, 1, 'Malware Infection',
'Cybersecurity Risk', 4, 5, 2, 4, 'Mitigated'),

(103, 2, 'Core System Downtime',
'Technology Risk', 5, 5, 3, 4, 'Open'),

(104, 2, 'Data Backup Failure',
'Technology Risk', 4, 4, 2, 3, 'Mitigated'),

(105, 3, 'Financial Reporting Error',
'Financial Risk', 4, 4, 2, 3, 'Mitigated'),

(106, 4, 'Transaction Processing Failure',
'Process Risk', 5, 4, 3, 3, 'Open'),

(107, 5, 'Critical Vendor Disruption',
'Third Party Risk', 4, 5, 3, 4, 'Open'),

(108, 6, 'Compliance Reporting Failure',
'Compliance Risk', 3, 5, 1, 3, 'Accepted');

-- 8. Insert January Incident Records

INSERT OR IGNORE INTO risk_incidents VALUES

(1001, 101, 'Unauthorized Login Attempt',
'High', '2026-01-05 09:00:00',
'2026-01-05 15:00:00',
25000, 8, 'Access Control Weakness', 'Resolved'),

(1002, 102, 'Endpoint Malware Detection',
'Critical', '2026-01-10 08:00:00',
'2026-01-10 14:00:00',
150000, 4, 'Malicious Attachment', 'Resolved'),

(1003, 103, 'Application Server Outage',
'High', '2026-01-15 10:00:00',
'2026-01-15 22:00:00',
100000, 8, 'Hardware Failure', 'Resolved'),

(1004, 104, 'Scheduled Backup Failure',
'Medium', '2026-01-20 08:00:00',
'2026-01-20 18:00:00',
20000, 24, 'Configuration Error', 'Resolved'),

(1005, 105, 'Incorrect Financial Report',
'Medium', '2026-01-23 09:00:00',
'2026-01-24 09:00:00',
50000, 24, 'Manual Processing Error', 'Resolved'),

(1006, 106, 'Delayed Transaction Processing',
'High', '2026-01-27 08:00:00',
'2026-01-27 18:00:00',
75000, 8, 'Process Failure', 'Resolved'),

(1007, 107, 'Supplier Service Interruption',
'High', '2026-01-28 08:00:00',
'2026-01-28 14:00:00',
60000, 8, 'Vendor Failure', 'Resolved'),

(1008, 108, 'Compliance Submission Delay',
'Low', '2026-01-30 08:00:00',
'2026-01-31 08:00:00',
10000, 48, 'Process Failure', 'Resolved');

-- 9. Insert February Incident Records

INSERT OR IGNORE INTO risk_incidents VALUES

(1009, 101, 'Privileged Access Violation',
'Critical', '2026-02-03 08:00:00',
'2026-02-03 18:00:00',
200000, 4, 'Access Control Weakness', 'Resolved'),

(1010, 102, 'Malware Alert Investigation',
'High', '2026-02-06 10:00:00',
'2026-02-06 15:00:00',
80000, 8, 'Malicious Attachment', 'Resolved'),

(1011, 103, 'Core Banking System Failure',
'Critical', '2026-02-10 08:00:00',
'2026-02-10 20:00:00',
300000, 4, 'Hardware Failure', 'Resolved'),

(1012, 104, 'Backup Configuration Incident',
'Medium', '2026-02-14 09:00:00',
'2026-02-14 17:00:00',
15000, 24, 'Configuration Error', 'Resolved'),

(1013, 105, 'Invoice Reconciliation Error',
'Medium', '2026-02-18 08:00:00',
'2026-02-19 12:00:00',
40000, 24, 'Manual Processing Error', 'Resolved'),

(1014, 106, 'Duplicate Transaction Processing',
'High', '2026-02-21 08:00:00',
'2026-02-21 15:00:00',
125000, 8, 'Process Failure', 'Resolved'),

(1015, 107, 'Vendor Platform Outage',
'High', '2026-02-24 08:00:00',
'2026-02-24 18:00:00',
90000, 8, 'Vendor Failure', 'Resolved'),

(1016, 108, 'Delayed Compliance Review',
'Low', '2026-02-26 08:00:00',
'2026-02-27 08:00:00',
5000, 48, 'Process Failure', 'Resolved');

-- 10. Insert March Incident Records

INSERT OR IGNORE INTO risk_incidents VALUES

(1017, 101, 'Access Policy Violation',
'High', '2026-03-03 08:00:00',
'2026-03-03 14:00:00',
50000, 8, 'Access Control Weakness', 'Resolved'),

(1018, 102, 'Security Threat Investigation',
'Critical', '2026-03-07 08:00:00',
'2026-03-07 16:00:00',
250000, 4, 'Malicious Attachment', 'Resolved'),

(1019, 103, 'Database Service Disruption',
'Critical', '2026-03-10 08:00:00',
'2026-03-10 20:00:00',
350000, 4, 'Hardware Failure', 'Resolved'),

(1020, 104, 'Backup Verification Failure',
'Medium', '2026-03-14 08:00:00',
'2026-03-14 18:00:00',
10000, 24, 'Configuration Error', 'Resolved'),

(1021, 105, 'Payment Reconciliation Exception',
'Medium', '2026-03-18 08:00:00',
'2026-03-18 20:00:00',
30000, 24, 'Manual Processing Error', 'Resolved'),

(1022, 106, 'Transaction Queue Failure',
'High', '2026-03-24 08:00:00',
NULL,
70000, 8, 'Process Failure', 'In Progress'),

(1023, 107, 'Critical Vendor Service Issue',
'High', '2026-03-27 08:00:00',
NULL,
45000, 8, 'Vendor Failure', 'Open'),

(1024, 108, 'Compliance Review Exception',
'Low', '2026-03-31 12:00:00',
NULL,
5000, 48, 'Process Failure', 'Open');

-- 11. Insert Risk Control Records

INSERT OR IGNORE INTO risk_controls VALUES

(1, 101, 'Multi-Factor Authentication',
'Preventive', 'Effective', '2026-03-01'),

(2, 101, 'Privileged Access Monitoring',
'Detective', 'Partially Effective', '2026-03-01'),

(3, 102, 'Endpoint Detection and Response',
'Detective', 'Effective', '2026-03-05'),

(4, 102, 'Email Security Filtering',
'Preventive', 'Effective', '2026-03-05'),

(5, 103, 'High Availability Infrastructure',
'Preventive', 'Partially Effective', '2026-03-10'),

(6, 104, 'Automated Backup Monitoring',
'Detective', 'Effective', '2026-03-10'),

(7, 105, 'Financial Reconciliation',
'Detective', 'Effective', '2026-03-12'),

(8, 106, 'Transaction Validation Controls',
'Preventive', 'Partially Effective', '2026-03-15'),

(9, 107, 'Vendor SLA Monitoring',
'Detective', 'Partially Effective', '2026-03-18'),

(10, 107, 'Vendor Contingency Plan',
'Corrective', 'Ineffective', '2026-03-18'),

(11, 108, 'Compliance Review Checklist',
'Preventive', 'Effective', '2026-03-20'),

(12, 103, 'Disaster Recovery Procedure',
'Corrective', 'Effective', '2026-03-20');

-- 12. Insert Corrective Action Records

INSERT OR IGNORE INTO risk_remediation VALUES

(1, 1002, 'Strengthen Email Security Controls',
'2026-01-10', '2026-01-25',
'2026-01-23', 'Closed'),

(2, 1003, 'Replace Faulty Infrastructure',
'2026-01-15', '2026-02-15',
'2026-02-10', 'Closed'),

(3, 1009, 'Review Privileged Access Permissions',
'2026-02-03', '2026-02-20',
NULL, 'In Progress'),

(4, 1011, 'Improve System Availability',
'2026-02-10', '2026-03-10',
NULL, 'Open'),

(5, 1015, 'Review Vendor Service Agreement',
'2026-02-24', '2026-03-15',
NULL, 'In Progress'),

(6, 1018, 'Improve Threat Detection Rules',
'2026-03-07', '2026-03-25',
NULL, 'Open'),

(7, 1019, 'Implement Database Failover',
'2026-03-10', '2026-04-10',
NULL, 'In Progress'),

(8, 1022, 'Improve Transaction Queue Monitoring',
'2026-03-24', '2026-04-15',
NULL, 'Open'),

(9, 1023, 'Activate Vendor Contingency Plan',
'2026-03-27', '2026-03-30',
NULL, 'Open'),

(10, 1024, 'Complete Compliance Review',
'2026-03-31', '2026-04-05',
NULL, 'Open');

-- 13. Create Indexes

CREATE INDEX IF NOT EXISTS idx_risk_department
ON risk_register(department_id);

CREATE INDEX IF NOT EXISTS idx_risk_incident
ON risk_incidents(risk_id);

CREATE INDEX IF NOT EXISTS idx_incident_status
ON risk_incidents(incident_status);

CREATE INDEX IF NOT EXISTS idx_incident_date
ON risk_incidents(reported_at);

CREATE INDEX IF NOT EXISTS idx_incident_severity
ON risk_incidents(severity);

CREATE INDEX IF NOT EXISTS idx_risk_controls
ON risk_controls(risk_id);

CREATE INDEX IF NOT EXISTS idx_remediation_status
ON risk_remediation(action_status);

CREATE INDEX IF NOT EXISTS idx_remediation_incident
ON risk_remediation(incident_id);

-- 14. Create Risk Assessment View

CREATE VIEW IF NOT EXISTS risk_assessment AS
SELECT
    r.risk_id,
    d.department_name,
    r.risk_name,
    r.risk_category,
    r.inherent_likelihood * r.inherent_impact
        AS inherent_risk_score,
    r.residual_likelihood * r.residual_impact
        AS residual_risk_score,
    ROUND(
        100.0 * (
            1.0 -
            (r.residual_likelihood * r.residual_impact)
            / CAST(
                r.inherent_likelihood * r.inherent_impact
                AS REAL
            )
        ), 2
    ) AS risk_reduction_percentage,
    CASE
        WHEN r.residual_likelihood *
             r.residual_impact >= 20
            THEN 'Critical'
        WHEN r.residual_likelihood *
             r.residual_impact >= 12
            THEN 'High'
        WHEN r.residual_likelihood *
             r.residual_impact >= 6
            THEN 'Medium'
        ELSE 'Low'
    END AS residual_risk_level,
    r.risk_status
FROM risk_register r
INNER JOIN risk_departments d
    ON r.department_id = d.department_id;

-- 15. Display Risk Register Assessment

SELECT *
FROM risk_assessment
ORDER BY residual_risk_score DESC, risk_id;

-- 16. Risk Category Analysis

SELECT
    risk_category,
    COUNT(*) AS total_risks,
    ROUND(AVG(inherent_risk_score), 2)
        AS avg_inherent_risk,
    ROUND(AVG(residual_risk_score), 2)
        AS avg_residual_risk
FROM risk_assessment
GROUP BY risk_category
ORDER BY avg_residual_risk DESC;

-- 17. Risk Ranking Analysis

SELECT
    risk_id,
    risk_name,
    residual_risk_score,
    RANK() OVER (
        ORDER BY residual_risk_score DESC
    ) AS risk_rank
FROM risk_assessment;

-- 18. Create Incident Summary View

CREATE VIEW IF NOT EXISTS risk_incident_summary AS
SELECT
    i.incident_id,
    d.department_name,
    r.risk_category,
    i.incident_name,
    i.severity,
    i.reported_at,
    i.resolved_at,
    i.financial_loss,
    i.sla_hours,
    i.root_cause,
    i.incident_status,
    CASE
        WHEN i.resolved_at IS NOT NULL
        THEN ROUND(
            (JULIANDAY(i.resolved_at)
            - JULIANDAY(i.reported_at)) * 24,
            2
        )
        ELSE NULL
    END AS resolution_hours,
    ROUND(
        (
            JULIANDAY(
                COALESCE(
                    i.resolved_at,
                    '2026-03-31 23:59:59'
                )
            ) - JULIANDAY(i.reported_at)
        ) * 24,
        2
    ) AS elapsed_hours
FROM risk_incidents i
INNER JOIN risk_register r
    ON i.risk_id = r.risk_id
INNER JOIN risk_departments d
    ON r.department_id = d.department_id;

-- 19. Display All Incidents

SELECT *
FROM risk_incident_summary
ORDER BY reported_at;

-- 20. Incident Status Analysis

SELECT
    incident_status,
    COUNT(*) AS total_incidents
FROM risk_incidents
GROUP BY incident_status;

-- 21. Incident Severity Analysis

SELECT
    severity,
    COUNT(*) AS total_incidents,
    SUM(financial_loss) AS total_financial_loss
FROM risk_incidents
GROUP BY severity
ORDER BY
    CASE severity
        WHEN 'Critical' THEN 1
        WHEN 'High' THEN 2
        WHEN 'Medium' THEN 3
        ELSE 4
    END;

-- 22. Department-Wise Incident Analysis

SELECT
    department_name,
    COUNT(*) AS total_incidents,
    SUM(financial_loss) AS total_financial_loss,
    ROUND(AVG(resolution_hours), 2) AS mttr_hours
FROM risk_incident_summary
GROUP BY department_name
ORDER BY total_financial_loss DESC;

-- 23. Financial Loss Analysis

SELECT
    risk_category,
    COUNT(*) AS incident_count,
    SUM(financial_loss) AS total_loss,
    ROUND(AVG(financial_loss), 2) AS average_loss,
    MAX(financial_loss) AS highest_loss
FROM risk_incident_summary
GROUP BY risk_category
ORDER BY total_loss DESC;

-- 24. Root Cause Analysis

SELECT
    root_cause,
    COUNT(*) AS incident_count,
    SUM(financial_loss) AS financial_loss,
    DENSE_RANK() OVER (
        ORDER BY COUNT(*) DESC
    ) AS frequency_rank
FROM risk_incidents
GROUP BY root_cause
ORDER BY frequency_rank, financial_loss DESC;

-- 25. Mean Time to Resolve Analysis
-- Only resolved incidents are included.

SELECT
    severity,
    COUNT(*) AS resolved_incidents,
    ROUND(AVG(resolution_hours), 2) AS mttr_hours,
    MIN(resolution_hours) AS minimum_hours,
    MAX(resolution_hours) AS maximum_hours
FROM risk_incident_summary
WHERE incident_status = 'Resolved'
GROUP BY severity;

-- 26. Create SLA Breach Reporting View
-- Exact SLA boundary is considered compliant.

CREATE VIEW IF NOT EXISTS risk_sla_breaches AS
SELECT
    incident_id,
    department_name,
    incident_name,
    severity,
    incident_status,
    sla_hours,
    elapsed_hours,
    ROUND(elapsed_hours - sla_hours, 2)
        AS breach_hours
FROM risk_incident_summary
WHERE elapsed_hours > sla_hours;

-- 27. Display SLA Breaches

SELECT *
FROM risk_sla_breaches
ORDER BY breach_hours DESC;

-- 28. SLA Performance Summary

SELECT
    COUNT(*) AS total_incidents,
    SUM(
        CASE WHEN elapsed_hours > sla_hours
        THEN 1 ELSE 0 END
    ) AS sla_breaches,
    SUM(
        CASE WHEN incident_status = 'Resolved'
            AND elapsed_hours <= sla_hours
        THEN 1 ELSE 0 END
    ) AS resolved_within_sla,
    SUM(
        CASE WHEN incident_status <> 'Resolved'
            AND elapsed_hours <= sla_hours
        THEN 1 ELSE 0 END
    ) AS ongoing_within_sla
FROM risk_incident_summary;

-- 29. Resolved Incident SLA Compliance Rate

SELECT
    COUNT(*) AS resolved_incidents,
    SUM(
        CASE WHEN resolution_hours <= sla_hours
        THEN 1 ELSE 0 END
    ) AS resolved_within_sla,
    ROUND(
        100.0 * SUM(
            CASE WHEN resolution_hours <= sla_hours
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS sla_compliance_percentage
FROM risk_incident_summary
WHERE incident_status = 'Resolved';

-- 30. Monthly Incident Trend Analysis

SELECT
    STRFTIME('%Y-%m', reported_at)
        AS reporting_month,
    COUNT(*) AS total_incidents,
    SUM(financial_loss) AS total_financial_loss
FROM risk_incidents
GROUP BY STRFTIME('%Y-%m', reported_at)
ORDER BY reporting_month;

-- 31. Monthly Financial Loss Comparison

WITH monthly_losses AS (
    SELECT
        STRFTIME('%Y-%m', reported_at)
            AS reporting_month,
        SUM(financial_loss) AS monthly_loss
    FROM risk_incidents
    GROUP BY STRFTIME('%Y-%m', reported_at)
),
loss_comparison AS (
    SELECT
        reporting_month,
        monthly_loss,
        LAG(monthly_loss) OVER (
            ORDER BY reporting_month
        ) AS previous_month_loss
    FROM monthly_losses
)
SELECT
    reporting_month,
    monthly_loss,
    previous_month_loss,
    monthly_loss - previous_month_loss
        AS monthly_loss_change,
    ROUND(
        100.0 *
        (monthly_loss - previous_month_loss)
        / NULLIF(previous_month_loss, 0),
        2
    ) AS percentage_change
FROM loss_comparison;

-- 32. Cumulative Financial Loss Analysis

SELECT
    incident_id,
    reported_at,
    financial_loss,
    SUM(financial_loss) OVER (
        ORDER BY reported_at, incident_id
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS cumulative_financial_loss
FROM risk_incidents
ORDER BY reported_at, incident_id;

-- 33. Department-Wise Incident Sequencing

SELECT
    incident_id,
    department_name,
    incident_name,
    reported_at,
    ROW_NUMBER() OVER (
        PARTITION BY department_name
        ORDER BY reported_at, incident_id
    ) AS incident_sequence
FROM risk_incident_summary;

-- 34. Highest Financial Loss Incidents

SELECT
    incident_id,
    incident_name,
    department_name,
    financial_loss,
    DENSE_RANK() OVER (
        ORDER BY financial_loss DESC
    ) AS loss_rank
FROM risk_incident_summary
ORDER BY loss_rank
LIMIT 5;

-- 35. Open Incident Monitoring

SELECT
    incident_id,
    department_name,
    incident_name,
    severity,
    incident_status,
    elapsed_hours,
    sla_hours
FROM risk_incident_summary
WHERE incident_status <> 'Resolved'
ORDER BY elapsed_hours DESC;

-- 36. Risk Control Effectiveness Analysis

SELECT
    effectiveness,
    COUNT(*) AS total_controls
FROM risk_controls
GROUP BY effectiveness
ORDER BY total_controls DESC;

-- 37. Control Type Analysis

SELECT
    control_type,
    COUNT(*) AS total_controls
FROM risk_controls
GROUP BY control_type;

-- 38. Weak Control Identification

SELECT
    c.control_id,
    r.risk_name,
    c.control_name,
    c.control_type,
    c.effectiveness,
    c.last_review_date
FROM risk_controls c
INNER JOIN risk_register r
    ON c.risk_id = r.risk_id
WHERE c.effectiveness <> 'Effective';

-- 39. Control Coverage by Risk

SELECT
    r.risk_id,
    r.risk_name,
    COUNT(c.control_id) AS total_controls,
    SUM(
        CASE WHEN c.effectiveness = 'Effective'
        THEN 1 ELSE 0 END
    ) AS effective_controls
FROM risk_register r
LEFT JOIN risk_controls c
    ON r.risk_id = c.risk_id
GROUP BY r.risk_id, r.risk_name;

-- 40. Corrective Action Status Analysis

SELECT
    action_status,
    COUNT(*) AS total_actions
FROM risk_remediation
GROUP BY action_status;

-- 41. Overdue Remediation Analysis

SELECT
    a.action_id,
    i.incident_name,
    a.action_description,
    a.due_date,
    a.action_status,
    CAST(
        JULIANDAY('2026-03-31')
        - JULIANDAY(a.due_date)
        AS INTEGER
    ) AS overdue_days
FROM risk_remediation a
INNER JOIN risk_incidents i
    ON a.incident_id = i.incident_id
WHERE a.action_status <> 'Closed'
AND DATE(a.due_date) < DATE('2026-03-31')
ORDER BY overdue_days DESC;

-- 42. Corrective Action Closure Rate

SELECT
    COUNT(*) AS total_actions,
    SUM(
        CASE WHEN action_status = 'Closed'
        THEN 1 ELSE 0 END
    ) AS closed_actions,
    ROUND(
        100.0 * SUM(
            CASE WHEN action_status = 'Closed'
            THEN 1 ELSE 0 END
        ) / NULLIF(COUNT(*), 0),
        2
    ) AS closure_rate
FROM risk_remediation;

-- 43. Key Risk Indicator Reporting
-- Thresholds are illustrative, not regulatory limits.

WITH kri_metrics AS (
    SELECT
        'SLA Breaches' AS indicator,
        COUNT(*) AS actual_value,
        5 AS threshold
    FROM risk_sla_breaches

    UNION ALL

    SELECT
        'Critical Incidents',
        COUNT(*),
        3
    FROM risk_incidents
    WHERE severity = 'Critical'

    UNION ALL

    SELECT
        'Overdue Remediation Actions',
        COUNT(*),
        2
    FROM risk_remediation
    WHERE action_status <> 'Closed'
    AND DATE(due_date) < DATE('2026-03-31')

    UNION ALL

    SELECT
        'High Residual Risks',
        COUNT(*),
        2
    FROM risk_assessment
    WHERE residual_risk_score >= 12

    UNION ALL

    SELECT
        'Ineffective Controls',
        COUNT(*),
        0
    FROM risk_controls
    WHERE effectiveness = 'Ineffective'
)
SELECT
    indicator,
    actual_value,
    threshold,
    CASE
        WHEN actual_value > threshold
            THEN 'RED'
        WHEN actual_value = threshold
            THEN 'AMBER'
        ELSE 'GREEN'
    END AS kri_status
FROM kri_metrics;

-- 44. Create Management Summary View

CREATE VIEW IF NOT EXISTS risk_management_summary AS
SELECT
    (SELECT COUNT(*) FROM risk_departments)
        AS total_departments,

    (SELECT COUNT(*) FROM risk_register)
        AS total_risks,

    COUNT(*) AS total_incidents,

    SUM(
        CASE WHEN incident_status = 'Resolved'
        THEN 1 ELSE 0 END
    ) AS resolved_incidents,

    SUM(
        CASE WHEN incident_status <> 'Resolved'
        THEN 1 ELSE 0 END
    ) AS unresolved_incidents,

    SUM(
        CASE WHEN severity = 'Critical'
        THEN 1 ELSE 0 END
    ) AS critical_incidents,

    SUM(financial_loss) AS total_financial_loss,

    ROUND(AVG(resolution_hours), 2)
        AS mttr_hours,

    (SELECT COUNT(*) FROM risk_sla_breaches)
        AS sla_breaches,

    (SELECT COUNT(*) FROM risk_controls)
        AS total_controls,

    (SELECT COUNT(*) FROM risk_remediation)
        AS remediation_actions,

    (
        SELECT COUNT(*)
        FROM risk_remediation
        WHERE action_status <> 'Closed'
        AND DATE(due_date) < DATE('2026-03-31')
    ) AS overdue_actions

FROM risk_incident_summary;

-- 45. Display Management Summary

SELECT *
FROM risk_management_summary;

-- 46. Final Data Validation

SELECT
    (SELECT COUNT(*) FROM risk_departments)
        AS departments,

    (SELECT COUNT(*) FROM risk_register)
        AS registered_risks,

    (SELECT COUNT(*) FROM risk_incidents)
        AS incidents,

    (SELECT COUNT(*) FROM risk_controls)
        AS controls,

    (SELECT COUNT(*) FROM risk_remediation)
        AS remediation_actions,

    (
        SELECT COUNT(
            DISTINCT STRFTIME('%Y-%m', reported_at)
        )
        FROM risk_incidents
    ) AS reporting_months;

-- 47. Database Integrity Validation

PRAGMA foreign_key_check;

PRAGMA integrity_check;

-- END OF PROJECT 15