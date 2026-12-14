-- PROJECT 5: EMPLOYEE PAYROLL & SALARY ANALYSIS
-- Database: SQLite
-- Dataset: Synthetic employee payroll data
-- Currency: INR

PRAGMA foreign_keys = ON;

-- 1. CREATE DEPARTMENTS TABLE

CREATE TABLE IF NOT EXISTS payroll_departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL UNIQUE
);

-- 2. CREATE EMPLOYEES TABLE

CREATE TABLE IF NOT EXISTS payroll_employees (
    employee_id INTEGER PRIMARY KEY,
    employee_name TEXT NOT NULL,
    department_id INTEGER NOT NULL,
    designation TEXT NOT NULL,
    joining_date TEXT NOT NULL,
    FOREIGN KEY (department_id)
        REFERENCES payroll_departments(department_id)
);

-- 3. CREATE PAYROLL TABLE

CREATE TABLE IF NOT EXISTS payroll_records (
    payroll_id INTEGER PRIMARY KEY,
    employee_id INTEGER NOT NULL,
    payroll_month TEXT NOT NULL,
    basic_salary REAL NOT NULL,
    allowances REAL NOT NULL,
    deductions REAL NOT NULL,
    FOREIGN KEY (employee_id)
        REFERENCES payroll_employees(employee_id),
    UNIQUE (employee_id, payroll_month)
);

-- 4. INSERT DEPARTMENTS

INSERT OR IGNORE INTO payroll_departments VALUES
(1, 'Information Technology'),
(2, 'Cybersecurity'),
(3, 'Finance'),
(4, 'Human Resources'),
(5, 'Operations');

-- 5. INSERT EMPLOYEES

INSERT OR IGNORE INTO payroll_employees VALUES
(101, 'Aarav Sharma', 1, 'IT Analyst', '2023-01-15'),
(102, 'Priya Mehta', 2, 'Security Analyst', '2022-06-10'),
(103, 'Rohan Patel', 3, 'Finance Analyst', '2021-08-20'),
(104, 'Neha Shah', 4, 'HR Executive', '2023-03-12'),
(105, 'Karan Desai', 5, 'Operations Manager', '2020-11-05'),
(106, 'Ananya Rao', 1, 'System Administrator', '2022-09-18'),
(107, 'Vikram Joshi', 2, 'Cybersecurity Engineer', '2021-04-25'),
(108, 'Sneha Kapoor', 3, 'Financial Controller', '2019-07-30');

-- 6. INSERT PAYROLL RECORDS

INSERT OR IGNORE INTO payroll_records VALUES
(1, 101, '2026-01', 55000, 12000, 5000),
(2, 102, '2026-01', 65000, 15000, 7000),
(3, 103, '2026-01', 60000, 14000, 6000),
(4, 104, '2026-01', 45000, 10000, 4000),
(5, 105, '2026-01', 90000, 20000, 10000),
(6, 106, '2026-01', 58000, 13000, 5500),
(7, 107, '2026-01', 85000, 18000, 9000),
(8, 108, '2026-01', 110000, 25000, 12000),

(9, 101, '2026-02', 55000, 12000, 5000),
(10, 102, '2026-02', 65000, 15000, 7000),
(11, 103, '2026-02', 60000, 14000, 6000),
(12, 104, '2026-02', 45000, 10000, 4000),
(13, 105, '2026-02', 90000, 20000, 10000),
(14, 106, '2026-02', 58000, 13000, 5500),
(15, 107, '2026-02', 85000, 18000, 9000),
(16, 108, '2026-02', 110000, 25000, 12000);

-- 7. EMPLOYEE PAYROLL DETAILS

SELECT
    e.employee_name,
    d.department_name,
    p.payroll_month,
    p.basic_salary,
    p.allowances,
    p.deductions,
    p.basic_salary + p.allowances AS gross_salary,
    p.basic_salary + p.allowances - p.deductions
        AS net_salary
FROM payroll_records p
JOIN payroll_employees e
    ON p.employee_id = e.employee_id
JOIN payroll_departments d
    ON e.department_id = d.department_id
ORDER BY p.payroll_month, e.employee_name;

-- 8. MONTHLY PAYROLL EXPENSE

SELECT
    payroll_month,
    SUM(basic_salary + allowances) AS total_gross_salary,
    SUM(deductions) AS total_deductions,
    SUM(basic_salary + allowances - deductions)
        AS total_net_salary
FROM payroll_records
GROUP BY payroll_month
ORDER BY payroll_month;

-- 9. DEPARTMENT-WISE PAYROLL COST

SELECT
    d.department_name,
    SUM(p.basic_salary + p.allowances) AS gross_payroll,
    SUM(p.basic_salary + p.allowances - p.deductions)
        AS net_payroll
FROM payroll_records p
JOIN payroll_employees e
    ON p.employee_id = e.employee_id
JOIN payroll_departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY gross_payroll DESC;

-- 10. AVERAGE SALARY BY DEPARTMENT

SELECT
    d.department_name,
    ROUND(
        AVG(p.basic_salary + p.allowances - p.deductions),
        2
    ) AS average_net_salary
FROM payroll_records p
JOIN payroll_employees e
    ON p.employee_id = e.employee_id
JOIN payroll_departments d
    ON e.department_id = d.department_id
GROUP BY d.department_name
ORDER BY average_net_salary DESC;

-- 11. EMPLOYEE SALARY RANKING

SELECT
    e.employee_name,
    p.payroll_month,
    p.basic_salary + p.allowances - p.deductions
        AS net_salary,
    DENSE_RANK() OVER (
        PARTITION BY p.payroll_month
        ORDER BY
            p.basic_salary + p.allowances - p.deductions DESC
    ) AS salary_rank
FROM payroll_records p
JOIN payroll_employees e
    ON p.employee_id = e.employee_id
ORDER BY p.payroll_month, salary_rank;

-- 12. PAYROLL COST BY DESIGNATION

SELECT
    e.designation,
    SUM(p.basic_salary + p.allowances) AS gross_payroll,
    SUM(p.basic_salary + p.allowances - p.deductions)
        AS net_payroll
FROM payroll_records p
JOIN payroll_employees e
    ON p.employee_id = e.employee_id
GROUP BY e.designation
ORDER BY gross_payroll DESC;

-- 13. TOTAL PAYROLL SUMMARY

SELECT
    COUNT(*) AS payroll_records,
    SUM(basic_salary) AS total_basic_salary,
    SUM(allowances) AS total_allowances,
    SUM(deductions) AS total_deductions,
    SUM(basic_salary + allowances) AS total_gross_salary,
    SUM(basic_salary + allowances - deductions)
        AS total_net_salary
FROM payroll_records;

