# 📊 SQL & Data Analytics Projects

A collection of SQL projects focused on database management, business intelligence, financial analysis, and data-driven decision-making.

## 📈 Project 1: SQL Sales Data Analysis

### Overview
A beginner-friendly SQL project that analyzes synthetic sales transactions to generate business and financial insights.

### Technologies Used
- SQL
- SQLite
- GitHub Codespaces
- Git & GitHub

### Features
- Creates a sales database table
- Inserts sample sales transactions
- Calculates total revenue
- Analyzes revenue by product
- Analyzes revenue by category
- Generates monthly revenue summaries
- Sorts products by revenue performance

### Dataset
- Dataset Type: Synthetic
- Number of Transactions: 8
- Currency: INR (illustrative)
- Analysis Period: January to April 2026

### Analysis Results
   Metric	          Result
- Total Revenue	     ₹264,500
- Laptop Revenue	 ₹165,000
- Monitor Revenue	 ₹60,000
- Mouse Revenue	     ₹20,000
- Keyboard Revenue	 ₹19,500

### How to Run
Execute the SQL script using SQLite:

sqlite3 sales_analysis.db < sales_analysis.sql

To verify total revenue:

sqlite3 -header -column sales_analysis.db "SELECT SUM(quantity * unit_price) AS total_revenue FROM sales;"

### Future Improvements
- Advanced SQL queries
- JOIN operations
- Window functions
- Financial reporting
- Sales forecasting
- SQL-based business dashboards
- Power BI integration

### Project Status
Version 1.0 - Initial implementation completed.

### 👨‍💻 Author
Prithviraj Pore

https://github.com/porepruthvirajbharat-oss

## Project 2: SQL Financial Expense & Budget Analysis

### Overview
A SQL-based financial analytics project that evaluates departmental budgets, actual expenditure, spending trends, and budget variances using synthetic financial data.

### Technologies Used
- SQL
- SQLite
- Common Table Expressions (CTEs)
- SQL JOIN operations
- Aggregate functions
- GitHub Codespaces

### Features
- Creates departmental budget and expense tables
- Records financial transactions
- Calculates total departmental budgets
- Analyzes actual expenditure
- Compares budgeted versus actual expenses
- Calculates budget utilization percentages
- Identifies departments exceeding their budgets
- Generates monthly financial reports
- Analyzes expenses by category

### Dataset
- Dataset Type: Synthetic
- Departments: 5
- Budget Records: 10
- Expense Transactions: 16
- Analysis Period: January–February 2026
- Currency: INR (illustrative)

### Financial Analysis Results
   Metric & Result
- Total Budget: ₹13,40,000
- Total Expenses:	₹11,30,000
- Overall Budget Difference: ₹2,10,000
- January Expenses: ₹5,35,000
- February Expenses: ₹5,95,000

### How to Run
Run the SQL script using SQLite:

sqlite3 -header -column financial_expense_analysis.db < financial_expense_analysis.sql

To verify total expenses:

sqlite3 -header -column financial_expense_analysis.db "SELECT COUNT(*) AS total_transactions, SUM(expense_amount) AS total_expenses FROM expenses;"

### Key SQL Concepts
- INNER JOIN
- LEFT JOIN
- GROUP BY
- SUM
- CASE
- COALESCE
- NULLIF
- Common Table Expressions (CTEs)
- Date functions

### Business Applications
- Financial Planning & Analysis
- Departmental Budget Monitoring
- Expense Management
- Budget Variance Analysis
- Management Reporting
- Business Intelligence

### Future Improvements
- Budget forecasting
- Advanced financial dashboards
- Power BI integration
- Automated monthly reporting
- Departmental spending trend analysis
- Financial KPI monitoring

### Project Status
Version 1.0 - Initial implementation completed.

## Project 3: SQL Banking Customer Database Analysis

### Overview
A SQL-based banking analytics project that analyzes synthetic customer, account, and transaction data.

The project demonstrates relational database design, customer segmentation, account analysis, and financial transaction reporting.

### Technologies Used
- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Aggregate Functions
- GitHub Codespaces

### Database Structure
The project contains three related tables:

- Customers: Customer profiles and segmentation
- Accounts: Account types, balances, and status
- Transactions: Deposits, withdrawals, and transaction dates

### Features
- Creates a relational banking database
- Analyzes customer segments
- Calculates account balances by account type
- Identifies high-value customers
- Analyzes deposits and withdrawals
- Generates monthly transaction reports
- Evaluates account status
- Performs customer-level transaction analysis

### Dataset
- Dataset Type: Synthetic
- Total Customers: 8
- Total Accounts: 8
- Total Transactions: 12
- Currency: INR (illustrative)
- Analysis Period: January–February 2026

### Customer Segmentation Results

### Customer Segment	Customers
- Retail	3
- Premium	3
- Corporate	2
- Total	8

### Account Status Results
- Active Accounts: 7
- Inactive Accounts: 1

### Monthly Transaction Analysis
Month, Transaction Type &	Count	Amount (INR)
- January 2026 - Deposit - 3 - 170,000
- January 2026 - Withdrawal - 3 - 95,000
- February 2026 - Deposit - 4 - 370,000
- February 2026 - Withdrawal - 2 - 30,000

### How to Run
- Run the SQL script using SQLite:

sqlite3 -header -column banking_customer_analysis.db < banking_customer_analysis.sql

- To verify the total number of customers:

sqlite3 -header -column banking_customer_analysis.db "SELECT COUNT(*) AS total_customers FROM customers;"

### SQL Concepts Demonstrated
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- CASE
- SUM
- COUNT
- Date Functions

### Business Applications
- Banking Customer Analytics
- Customer Segmentation
- Account Portfolio Analysis
- Banking Transaction Reporting
- Financial Services Analytics
- Business Intelligence

### Future Improvements
- Customer profitability analysis
- Credit card transaction analytics
- Customer retention analysis
- Banking risk analysis
- Advanced SQL window functions
- Power BI dashboard integration

### Project Status
Version 1.0 - Initial implementation completed.

---

## Project 4: SQL Retail Banking Transaction Analysis

### Overview
A SQL-based banking analytics project that evaluates synthetic retail banking transactions, customer activity, deposits, withdrawals, and account-level cash flows.

The project demonstrates advanced SQL analysis using window functions, transaction ranking, and financial reporting.

### Technologies Used
- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions
- Window Functions
- GitHub Codespaces

### Database Structure
The project contains three related tables:

- Retail Customers
- Retail Accounts
- Retail Transactions

### Features
- Analyzes deposits and withdrawals
- Calculates monthly transaction volumes
- Identifies high-value transactions
- Evaluates customer transaction activity
- Calculates account-level net cash flows
- Generates running transaction totals
- Compares transactions using LAG()
- Ranks transactions using ROW_NUMBER()
- Generates rule-based transaction flags

### Dataset
- Dataset Type: Synthetic
- Customers: 6
- Accounts: 6
- Transactions: 18
- Currency: INR (illustrative)
- Analysis Period: January–March 2026

### Analysis Results
- Total Transactions: 18
- Total Transaction Value: ₹9,00,000
- Monthly Transaction Analysis: Completed
- Customer Transaction Analysis: Completed
- High-Value Transaction Identification: Completed
- Running Cash Flow Analysis: Completed

### How to Run
Run the SQL script:

sqlite3 -header -column retail_banking_transaction_analysis.db < retail_banking_transaction_analysis.sql

Verify the transaction count and total value:

sqlite3 -header -column retail_banking_transaction_analysis.db "SELECT COUNT(*) AS total_transactions, SUM(transaction_amount) AS total_transaction_value FROM retail_transactions;"
`*`

### SQL Concepts Demonstrated
- INNER JOIN
- LEFT JOIN
- GROUP BY - SUM
- COUNT
- CASE
- Window Functions
- LAG()
- ROW_NUMBER()
- PARTITION BY
- ORDER BY

### Business Applications
- Retail Banking Analytics
- Transaction Monitoring
- Banking Operations Reporting
- Customer Activity Analysis
- Cash Flow Analysis
- Financial Data Analytics

### Security Note
This project uses synthetic banking data.

High-value transaction flags are illustrative
and do not establish suspicious of fraudulent activity.

### Future improvements
- Transaction anomaly detection
- Customer spending behavior analysis
- Fraud risk analytics
- Banking dashboards
- Power BI integration
- Advanced financial reporting

### Project Status
Version*1.0 - Initial implementation completed.

---

## Project 5: SQL Employee Payroll & Salary Analysis

### Overview
A SQL-based payroll analytics project that evaluates synthetic employee salary records, allowances, deductions, departmental payroll costs, and salary distributions.

The project demonstrates relational database design, financial calculations, SQL joins, and window functions.

### Technologies Used
- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Aggregate Functions
- Window Functions
- GitHub Codespaces

### Database Structure
The project contains three related tables:
- Payroll Departments
- Payroll Employees
- Payroll Records

### Features
- Calculates gross and net salaries
- Analyzes departmental payroll expenses
- Evaluates monthly payroll costs
- Calculates average salary by department
- Ranks salaries using DENSE_RANK()
- Analyzes payroll costs by designation
- Generates payroll management reports

### Dataset
- Dataset Type: Synthetic
- Departments: 5
- Employees: 8
- Payroll Records: 16
- Analysis Period: January–February 2026
- Currency: INR (illustrative)

### Payroll Analysis Results
| Metric | Result |
|---|---:|
| Total Basic Salary | INR 11,36,000 |
| Total Allowances | INR 2,54,000 |
| Total Deductions | INR 1,17,000 |
| Total Gross Salary | INR 13,90,000 |
| Total Net Payroll | INR 12,73,000 |

### How to Run
Run the SQL script:

sqlite3 -header -column employee_payroll_analysis.db < employee_payroll_analysis.sql

Verify payroll records and total net salary:

sqlite3 -header -column employee_payroll_analysis.db "SELECT COUNT(*) AS payroll_records, SUM(basic_salary + allowances - deductions) AS total_net_payroll FROM payroll_records;"

### SQL Concepts Demonstrated
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- GROUP BY
- SUM
- AVG
- ROUND - DENSE_RANK()
- PARTITION BY
- ORDER BY

### Business Applications
- Payroll Analytics
- Financial Rep*rting
- Departmental Cost Analysis - HR Analytics
- Workforce Cost Management
- Business Intelligence

### Future Improvements
- Payroll variance analysis
- Salary trend forecasting
- Payroll dashboards
- Power BI integration
- Advanced workforce analytics
- Automated payroll reporting

### Project Status
Version 1.0 - Initial implementation completed.

---

## Project 6: SQL Credit Card Transaction Analysis

### Overview
A SQL-based banking analytics project that evaluates synthetic credit card transactions, customer spending patterns, merchant categories, credit utilization, and portfolio performance.

The project demonstrates relational database design, financial analytics, transaction monitoring, and advanced SQL window functions.

### Technologies Used
- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Database Structure
The project contains three related tables:
- Credit Card Customers
- Credit Cards
- Credit Card Transactions

### Features
- Analyzes approved and declined transactions
- Evaluates monthly credit card spending
- Analyzes merchant category expenditure
- Calculates customer credit utilization
- Identifies high-value transactions
- Generates customer spending reports
- Classifies credit utilization levels
- Ranks monthly customer spending
- Compares previous transactions using LAG()
- Generates credit card portfolio summaries

### Dataset
- Dataset Type: Synthetic
- Customers: 6
- Credit Cards: 6
- Transactions: 18
- Approved Transactions: 17
- Declined Transactions: 1
- Currency: INR (illustrative)
- Analysis Period: January–March 2026

### Analysis Results
| Metric | Result |
|---|---:|
| Total Credit Cards | 6 |
| Total Transactions | 18 |
| Approved Transactions | 17 |
| Declined Transactions | 1 |
| Total Credit Limit | INR 18,80,000 |
| Total Outstanding Balance | INR 10,15,000 |
| Portfolio Credit Utilization | 53.99% |

### How to Run
Execute the SQL script:

sqlite3 -header -column credit_card_transaction_analysis.db < credit_card_transaction_analysis.sql

Verify transaction counts:

sqlite3 -header -column credit_card_transaction_analysis.db "SELECT COUNT(*) AS total_transactions, SUM(CASE THEN transaction_status = 'Approved* THEN 1 ELSE 0 END) AS approved_transactions FROM cc_transactions;"

### SQL Concepts Demonstrated
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- LEFT JOIN
- GROUP BY
- SUM
- COUNT
- CASE
- COALESCE
- CTEs
- TENSE_RANK()
- LAG()
- PARTITION BY

### Business Applications
- Credit Card Portfolio Analytics
- Banking Transaction Analysis
- Customer Spending Analysis - Credit Utilization Monitoring
- financial Risk Reporting
- Business Intelligence

### Security Note
This project uses synthetic banking data. Credit utilization classifications and high-value transaction indicators are illustrative and do not establish actual credit risk or fraudulent activity.

### Future Improvements
- Credit card fraud analytics
- Customer spending segmentation
- Credit risk indicators - Power BI dashboards
- Advanced transaction monitoring
- Financial portfolio reporting

### Project Status
Version 1.0 - Initial implementation completed.

---

## Project 7: SQL Loan Portfolio & Credit Risk Analysis

### Overview

A SQL-based banking analytics project designed to analyze synthetic loan portfolios, outstanding balances, repayment performance, and credit risk indicators.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Features

- Analyzes loan portfolio balances
- Calculates total loan disbursements
- Tracks outstanding loan amounts
- Evaluates repayment activity
- Identifies overdue installments
- Analyzes loan delinquency
- Generates credit risk indicators
- Produces loan portfolio reports

### Dataset

- Dataset Type: Synthetic
- Total Loans: 6
- Currency: INR (illustrative)

### Verified Analysis Results

| Metric | Result |
|---|---:|
| Total Loans | 6 |
| Total Disbursement | INR 1,11,00,000 |
| Total Outstanding | INR 97,00,000 |

### How to Run

sqlite3 -header -column loan_portfolio_analysis.db < loan_portfolio_analysis.sql

### Verify Loan Portfolio

sqlite3 -header -column loan_portfolio_analysis.db "SELECT COUNT(*) AS total_loans, SUM(original_amo*nt) AS total_disbursed, SUM(outsta*ding_balance) AS total_outstanding*FROM loans;"

### Business Applications

- Credit Risk Analysis
- Loan Portfolio Monitoring
- Banking Financial Analytics
- Delinquency Reporting
- Credit Exposure Analysis
- Risk Management Reporting

### Future Improvements

- Loan default probability analysis
- Credit risk dashboards
- Repayment forecasting
- Power BI integration
- Advanced delinquency analytics

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 8: SQL Banking Revenue & Profitability Analysis

### Overview

A SQL-based financial analytics project that evaluates synthetic banking revenue, interest expenses, operating costs, and profitability across multiple branches and banking products.

The project demonstrates financial performance reporting, relational database analysis, and advanced SQL window functions.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Database Structure

The project contains three related tables:

- Bank Branches
- Banking Products
- Banking Financials

### Features

- Calculates total banking revenue and costs
- Analyzes net profitability
- Evaluates monthly financial performance
- Compares branch-wise profitability
- Analyzes product-wise profitability
- Calculates net interest income
- Calculates cost-to-income ratios
- Evaluates profit margins
- Measures monthly profit growth
- Ranks branches by profitability

### Dataset

- Dataset Type: Synthetic
- Bank Branches: 4
- Banking Products: 5
- Financial Records: 24
- Analysis Period: January–March 2026
- Currency: INR (illustrative)

### Financial Analysis Results

| Metric | Result |
|---|---:|
| Total Revenue | INR 43,97,000 |
| Total Costs | INR 20,19,000 |
| Net Profit | INR 23,78,000 |
| Financial Records | 24 |
| Bank Branches | 4 |

### Branch-Wise Profitability

| Branch | Net Profit (INR) |
|---|---:|
| Mumbai Central | 10,14,000 |
| Bengaluru Central | 7,39,000 |
| Pune City | 4,29,000 |
| Ahmedabad Main | 1,96,000 |

### How to Run

Run the SQL script:

sqlite3 -header -column banking_profitability_analysis.db < banking_profitability_analysis.sql

Verify financial results:

sqlite3 -header -column banking_profitability_analysis.db "SELECT COUNT(*) AS records, SUM(interest_income + fee_income) AS revenue, SUM(interest_expense + operating_expense) AS costs, SUM(interest_income + fee_income - interest_expense - operating_expense) AS profit FROM banking_financials;"

### SQL Concepts Demonstrated

- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- GROUP BY
- SUM
- ROUND
- NULLIF
- CTEs
- LAG()
- DENSE_RANK()
- PARTITION BY

### Business Applications

- Banking Financial Analysis
- Revenue & Profitability Reporting
- Branch Performance Analysis
- Financial Planning & Analysis
- Banking Product Analytics
- Business Intelligence

### Security Note

This project uses synthetic banking financial data. The profitability calculations are simplified for educational purposes and do not represent audited banking financial statements.

### Future Improvements

- Banking profitability dashboards
- Power BI integration
- Financial forecasting
- Product profitability modeling
- Advanced banking KPI analysis
- Automated financial reporting

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 9: SQL Customer Account Balance Analysis

### Overview

A SQL-based banking analytics project that analyzes synthetic customer account balances, deposits, withdrawals, and financial transaction activity.

The project demonstrates account balance calculations, running balances, cash flow analysis, reconciliation, and advanced SQL window functions.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Database Structure

The project contains three related tables:

- Balance Customers
- Balance Accounts
- Balance Transactions

### Features

- Calculates opening and closing account balances
- Analyzes deposits and withdrawals
- Generates monthly cash flow reports
- Calculates running account balances
- Performs account balance reconciliation
- Identifies high-balance accounts
- Analyzes account transaction activity
- Compares previous transactions using LAG()
- Generates account portfolio summaries

### Dataset

- Dataset Type: Synthetic
- Customers: 6
- Accounts: 6
- Transactions: 16
- Analysis Period: January–March 2026
- Currency: INR (illustrative)

### Financial Analysis Results

| Metric | Result |
|---|---:|
| Total Accounts | 6 |
| Total Opening Balance | INR 18,40,000 |
| Total Deposits | INR 6,35,000 |
| Total Withdrawals | INR 2,42,000 |
| Net Cash Flow | INR 3,93,000 |
| Total Closing Balance | INR 22,33,000 |
| Average Closing Balance | INR 3,72,166.67 |

### How to Run

Execute the SQL script:

sqlite3 -header -column customer_account_balance_analysis.db < customer_account_balance_analysis.sql

Verify the account balances:

sqlite3 -header -column customer_account_balance_analysis.db "SELECT COUNT(*) AS total_accounts, SUM(opening_balance) AS total_opening_balance FROM balance_accounts;"

### SQL Concepts Demonstrated
- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- LEFT JOIN
- GROUP BY
- SUM - AVG
- ROUND
- CASE
- COALESCE
- TTEs
- LAG()
- PARTITION BY
- Window Functions

### Business Applications

- Banking Account Analytics
- Account Balance Reconciliation
- Cash Flow Analysis
- Customer Account Monitoring
- Banking Operations Resorting
- Financial Data Analytics
- Business Intelligence

### Security Note

This project uses synthetic banking data for educational purposes.

Account balances are calculated using opening balances and recorded transactions. The model does not include interest, fees, or other banking adjustments.

### Future Improvements

- Automated account reconciliation
- Daily balance reporting
- Account overdraft analysis
- Customer balance segmentation
- Power BI dashboards
- Advanced banking analytics

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 10: SQL Banking Deposits & Withdrawals Analysis

### Overview

A SQL-based banking analytics project that analyzes synthetic customer deposits, withdrawals, cash flows, and branch-level transaction activity.

The project demonstrates financial transaction analysis, banking operations reporting, customer activity analysis, and advanced SQL window functions.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Database Structure

The project contains four related tables:

- Deposit Branches
- Deposit Customers
- Deposit Accounts
- Deposit Transactions

### Features

- Analyzes customer deposits and withdrawals
- Calculates monthly banking cash flows
- Evaluates branch-wise transaction performance
- Identifies high-value withdrawals
- Calculates deposit-to-withdrawal ratios
- Analyzes daily banking activity
- Measures monthly deposit growth
- Ranks branches by net cash flow
- Generates banking transaction reports

### Dataset

- Dataset Type: Synthetic
- Branches: 4
- Customers: 8
- Accounts: 8
- Transactions: 24
- Analysis Period: January–March 2026
- Currency: INR (illustrative)

### Financial Analysis Results

| Metric | Result |
|---|---:|
| Total Transactions | 24 |
| Total Deposits | INR 10,10,000 |
| Total Withdrawals | INR 3,05,000 |
| Net Cash Flow | INR 7,05,000 |

### Branch-Wise Net Cash Flow

| Branch | Net Cash Flow (INR) |
|---|---:|
| Bengaluru Central | 3,07,000 |
| Mumbai Central | 2,10,000 |
| Pune City | 95,000 |
| Ahmedabad Main | 93,000 |

### How to Run

Execute the SQL script:

sqlite3 -header -column banking_deposits_withdrawals_analysis.db < banking_deposits_withdrawals_analysis.sql

Verify transaction totals:

sqlite3 -header -column banking_deposits_withdrawals_analysis.db "SELECT COUNT(*) AS total_transactions, SUM(CASE THEN transaction_type = 'Deposit' THEN transaction_amount ELSE 0 END) IS total_deposits, SUM(CASE WHEN transaction_type = 'Withdrawal' THEN transaction_amount_ELSE 0 END) AS total_withdrawals FROM deposit_transactions;"*```

### SQL Concepts Demonstrated

- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- LEFT JOIN
- GROUP BY
- SUM
- COUNT
- CASE
- NULLIF
- CTEs
- *AG()
- DENSE_RANK()
- PARTITION BY*

### Business Applications

- Retail Banking Analytics
- Deposit & Withdrawal Monitoring
- Branch Performance Analysis
- Banking Cash Flow Reporting
- Customer Transaction Analysis
- Financial Data Analytics
- Business Intelligence

### Security Note

This project uses synthetic banking data for educational purposes. Net cash flow is calculated from the sample transactions and does not represent a complete banking liquidity assessment.

### Future Improvements

- Automated deposit trend reporting
- Banking liquidity dashboards
- Customer transaction segmentation
- Deposit forecasting
- Power BI integration
- Advanced banking analytics

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 11: SQL Banking Fraud Transaction Detection

### Overview

A SQL-based banking transaction monitoring project that identifies unusual transaction patterns using rule-based detection techniques.

The project analyzes synthetic banking transactions to generate alerts for potentially unusual financial activity.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL JOIN Operations
- Common Table Expressions (CTEs)
- Window Functions
- GitHub Codespaces

### Database Structure

The project contains three related tables:

- Fraud Customers
- Fraud Accounts
- Fraud Transactions

### Features

- Identifies high-value transactions
- Detects frequent daily transactions
- Analyzes rapid transaction activity
- Identifies transactions outside customers' home cities
- Detects repeated failed transactions
- Generates customer-level transaction indicators
- Creates rule-based transaction review flags
- Produces transaction monitoring reports

### Dataset

- Dataset Type: Synthetic
- Customers: 6
- Accounts: 6
- Transactions: 24
- Analysis Period: January–March 2026
- Currency: INR (illustrative)

### Analysis Results

| Metric | Result |
|---|---:|
| Total Transactions | 24 |
| Successful Transactions | 21 |
| Failed Transactions | 3 |
| High-Value Transactions | 7 |
| Account with Repeated Failures | 103 |
| Failed Transactions for Account 103 | 3 |

### How to Run

Execute the SQL script:

sqlite3 -header -column banking_fraud_detection.db < banking_fraud_detection.sql

Verify failed transactions:

sqlite3 -header -column banking_fraud_detection.db "SELECT account_id, COUNT(*) AS failed_transactions FROM fraud_transactions WHERE transaction_status = 'Failed' GROUP BY account_id HAVING COUNT(*) >= 3;"

### SQL Concepts Demonstrated

- PRIMARY KEY
- FOREIGN KEY
- INNER JOIN
- LEFT JOIN
- GROUP BY
- HAVING
- CASE
- COUNT
- SUM
- CTEs
- LAG()
- Date and Time Functions
- Window Functions

### Business Applications

- Banking Fraud Analytics
- Transaction Monitoring
- Financial Risk Analysis
- Banking Operations
- Financial Crime Investigation Support
- Security Analytics
- Business Intelligence

### Security Note

This project uses synthetic banking data for educational purposes.

Transaction alerts are indicators requiring further investigation and do not establish actual fraudulent activity.

The transaction thresholds are illustrative and are not official regulatory requirements.

### Future Improvements

- Advanced anomaly detection
- Customer transaction behavior profiling
- Automated risk scoring
- Power BI fraud monitoring dashboard
- Python integration
- Real-time transaction monitoring
- Financial crime analytics reporting

### Project Status

Version 1.0 - Initial implementation completed.



---

## Project 12: SQL Credit Risk & Loan Default Analysis

### Overview

A SQL-based banking analytics project designed to analyze credit risk exposure, loan delinquency, default indicators, portfolio performance, and expected credit losses using synthetic financial data.

The project demonstrates advanced SQL techniques for credit portfolio monitoring, risk migration analysis, and financial risk reporting.

### Technologies Used

- SQL
- SQLite
- Relational Database Design
- SQL Views
- Common Table Expressions (CTEs)
- Window Functions
- Financial Risk Analytics
- GitHub Codespaces
- Git and GitHub

### Database Structure

The project contains three related tables:

- risk_customers
- risk_loans
- credit_risk_snapshots

The project also includes a credit_risk_view for consolidated credit risk reporting.

### Features

- Analyzes outstanding loan exposure
- Calculates total overdue loan amounts
- Classifies loans into delinquency buckets
- Analyzes Days Past Due (DPD)
- Calculates illustrative loan default indicators
- Calculates Portfolio at Risk (PAR 30)
- Calculates non-performing loan indicators
- Analyzes monthly credit risk trends
- Evaluates loan product risk exposure
- Identifies credit risk migration
- Calculates illustrative Expected Credit Loss (ECL)
- Generates high-delinquency loan reports
- Performs database integrity validation

### Dataset

- Dataset Type: Synthetic
- Customers: 8
- Loans: 8
- Credit Risk Snapshots: 24
- Monthly Reporting Periods: 3
- Analysis Period: January to March 2026
- Reporting Date: 31 March 2026
- Currency: INR (illustrative)

### Credit Risk Analysis Results

| Metric | Result |
|---|---:|
| Total Loans | 8 |
| Total Credit Risk Snapshots | 24 |
| Monthly Reporting Periods | 3 |
| Total Outstanding Exposure | INR 1,45,20,000 |
| Total Overdue Amount | INR 1,95,000 |
| Loans with 30+ DPD | 3 |
| Loans with 90+ DPD | 2 |
| 90+ DPD Loan Count Ratio | 25% |

### Credit Risk Concepts Demonstrated

- Days Past Due (DPD)
- Portfolio at Risk (PAR)
- Non-Performing Loan Indicators (NPL)
- Expected Credit Loss (ECL)
- Exposure at Default (EAD)
- Probability of Default (PD)
- Loss Given Default (LGD)
- Credit Risk Migration
- Loan Delinquency Analysis
- Credit Portfolio Monitoring

### How to Run

Execute the SQL script using SQLite:

```bash
sqlite3 -bail -header -column credit_risk_loan_default_analysis.db < credit_risk_loan_default_analysis.sql
```

Verify the database records:

```bash
sqlite3 -header -column credit_risk_loan_default_analysis.db "SELECT COUNT(*) AS total_snapshots, COUNT(DISTINCT loan_id) AS total_loans, COUNT(DISTINCT reporting_date) AS reporting_periods FROM credit_risk_snapshots;"
```

### SQL Concepts Demonstrated

- PRIMARY KEY
- FOREIGN KEY
- UNIQUE Constraints
- CHECK Constraints
- INNER JOIN
- GROUP BY
- SUM
- COUNT
- AVG
- ROUND
- CASE
- NULLIF
- CREATE VIEW
- Common Table Expressions
- LAG()
- PARTITION BY
- Window Functions
- PRAGMA Foreign Key Validation

### Business Applications

- Banking Credit Risk Analytics
- Loan Portfolio Management
- Credit Exposure Monitoring
- Delinquency Reporting
- Financial Risk Management
- Loan Default Indicator Analysis
- Banking Management Reporting
- Business Intelligence

### Limitations

This project uses synthetic banking data for educational purposes.

Credit risk thresholds, default indicators, and expected credit loss assumptions are illustrative.

The model does not represent official regulatory loan classifications or an IFRS 9-compliant expected credit loss model.

### Future Improvements

- Advanced credit risk modeling
- Credit risk migration matrices
- Historical loan default analysis
- Python-based credit risk analytics
- Power BI credit risk dashboards
- Automated monthly risk reporting
- Portfolio stress testing
- Expected credit loss scenario analysis

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 13: SQL Anti-Money Laundering (AML) Transaction Monitoring

### Project Overview

This project demonstrates a SQL-based Anti-Money Laundering (AML) transaction monitoring system designed to support banking compliance, financial crime risk management, and transaction review activities.

The project uses synthetic banking data to analyze customer profiles, account activities, KYC compliance, domestic and cross-border transactions, and rule-based review alerts.

### Technologies Used

- SQL
- SQLite
- Git
- GitHub
- GitHub Codespaces
- Visual Studio Code

### Business Objectives

- Monitor banking transactions.
- Identify customers requiring KYC reviews.
- Analyze domestic and cross-border transactions.
- Identify pending and rejected transactions.
- Monitor customer transaction patterns.
- Generate rule-based review alerts.
- Support AML compliance reporting.
- Maintain database accuracy and integrity.

### Database Structure

| Database Object | Description |
|---|---|
| aml_customers | Customer profiles and KYC information |
| aml_accounts | Customer banking account information |
| aml_transactions | Banking transaction records |
| aml_review_alerts | Rule-based transaction review alerts |

### Key Analysis Performed

- Customer profile analysis
- KYC compliance analysis
- Account-level transaction analysis
- Domestic transaction monitoring
- Cross-border transaction monitoring
- Monthly transaction analysis
- Customer transaction behavior analysis
- Transaction status monitoring
- Previous transaction comparison
- Cumulative transaction analysis
- AML review alert generation
- Database integrity validation

### Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Customers | 8 |
| Total Bank Accounts | 8 |
| Total Transactions | 24 |
| Completed Transactions | 20 |
| Pending Transactions | 3 |
| Rejected Transactions | 1 |
| Verified KYC Customers | 5 |
| Pending KYC Customers | 2 |
| Expired KYC Customers | 1 |
| KYC Review Alerts | 9 |
| Transaction Status Review Alerts | 4 |
| Total Review Alerts | 13 |

### Key Business Insights

- Customers with pending or expired KYC require additional compliance review.
- Pending and rejected transactions can be identified for operational review.
- Customer-level transaction analysis supports financial crime monitoring.
- Monthly transaction analysis supports trend identification.
- Rule-based alerts help prioritize transactions for further investigation.
- A single transaction may generate multiple review alerts.
- Cross-border transactions are not automatically classified as suspicious.

### SQL Concepts Demonstrated

- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- UNIQUE Constraints
- CHECK Constraints
- INSERT OR IGNORE
- INNER JOIN
- GROUP BY
- ORDER BY
- SUM
- COUNT
- AVG
- ROUND
- CASE
- CREATE VIEW
- CREATE INDEX
- UNION ALL
- Common Table Expressions (CTEs)
- LAG()
- PARTITION BY
- Window Functions
- Cumulative Aggregation
- PRAGMA Foreign Key Validation

### Project File

aml_transaction_monitoring.sql

### How to Run

Execute the SQL script using SQLite:

```bash
sqlite3 -bail -header -column aml_transaction_monitoring.db < aml_transaction_monitoring.sql
```

Verify the total transactions:

```bash
sqlite3 -header -column aml_transaction_monitoring.db "SELECT COUNT(transaction_id) AS total_transactions FROM aml_transactions;"
```

Verify the AML review alerts:

```bash
sqlite3 -header -column aml_transaction_monitoring.db "SELECT alert_type, COUNT(transaction_id) AS alert_count FROM aml_review_alerts GROUP BY alert_type;"
```

### Business Applications

- Banking and Financial Services
- Anti-Money Laundering
- Financial Crime Analytics
- Regulatory Compliance
- KYC Monitoring
- Transaction Monitoring
- Financial Risk Management
- Banking Operations
- Compliance Reporting
- Financial Data Analytics

### Disclaimer

This project uses synthetic data for educational and portfolio demonstration purposes. The generated review alerts are rule-based indicators and do not establish that money laundering or financial crime has occurred.

### Project Status

Version 1.0 - Initial implementation completed.


---

## Project 14: SQL Customer KYC & Data Quality Analysis

### Project Overview

This project demonstrates a SQL-based Know Your Customer (KYC) and customer data quality analysis system designed to support banking operations, regulatory compliance, customer information management, and financial risk monitoring.

The project uses synthetic banking customer records to identify missing information, invalid customer details, duplicate records, expired identity documents, KYC exceptions, and overdue remediation cases.

### Technologies Used

- SQL
- SQLite
- Git
- GitHub
- GitHub Codespaces
- Visual Studio Code

### Business Objectives

- Monitor customer KYC verification status.
- Identify missing customer information.
- Detect invalid email addresses and mobile numbers.
- Identify potential duplicate customer records.
- Monitor identity document expiry.
- Analyze customer risk categories.
- Evaluate branch-wise KYC verification performance.
- Calculate customer data completeness scores.
- Generate data quality exception reports.
- Monitor KYC remediation cases.
- Identify overdue remediation activities.
- Support compliance and management reporting.

### Database Structure

| Database Object | Object Type | Description |
|---|---|---|
| kyc_branches | Table | Bank branch master information |
| kyc_customers | Table | Customer profiles and KYC records |
| kyc_remediation | Table | KYC remediation and exception tracking |
| kyc_data_quality_scores | View | Customer data completeness scores |
| kyc_exceptions | View | Customer data quality and KYC exceptions |

### Key Analysis Performed

- Customer KYC status analysis
- Customer risk category analysis
- Missing customer information detection
- Invalid email address detection
- Invalid mobile number detection
- Duplicate email detection
- Duplicate mobile number detection
- Duplicate identity document detection
- Potential duplicate customer identification
- Missing identity document analysis
- Expired identity document analysis
- Pending KYC review
- Branch-wise KYC verification analysis
- Customer data completeness scoring
- Data quality classification
- KYC exception reporting
- Remediation status analysis
- Overdue remediation analysis
- Management summary reporting
- Database integrity validation

### Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Bank Branches | 4 |
| Total Customer Records | 12 |
| Verified KYC Records | 6 |
| Pending KYC Records | 4 |
| Expired KYC Records | 2 |
| High-Risk Customer Records | 3 |
| KYC Verification Rate | 50% |
| Missing Identity Documents | 1 |
| Expired Identity Documents | 2 |
| Potential Duplicate Document Groups | 1 |
| Total Remediation Cases | 6 |
| Overdue Remediation Cases | 6 |
| Total Data Quality Exceptions | 17 |
| Customer Records with Exceptions | 10 |

### Key Business Insights

- Only 50% of customer records have verified KYC status.
- Four customer records require pending KYC verification.
- Two customer records have expired KYC status.
- Three customer records are classified under the synthetic high-risk category.
- Seventeen data quality exceptions were identified across ten customer records.
- Missing and invalid customer information requires remediation.
- Duplicate identity documents require further investigation before records are merged.
- All six remediation cases are overdue as of the reporting date.
- Data completeness does not necessarily indicate data accuracy.
- A customer record can generate multiple data quality exceptions.
- KYC verification rates are calculated at the record level before duplicate resolution.

### SQL Concepts Demonstrated

- CREATE TABLE
- PRIMARY KEY
- FOREIGN KEY
- NOT NULL Constraints
- CHECK Constraints
- INSERT OR IGNORE
- INNER JOIN
- LEFT JOIN
- GROUP BY
- ORDER BY
- HAVING
- COUNT
- COUNT DISTINCT
- SUM
- ROUND
- CASE WHEN
- NULLIF
- TRIM
- LOWER
- UPPER
- LENGTH
- REPLACE
- LIKE
- GLOB
- DATE
- JULIANDAY
- CAST
- Common Table Expressions (CTEs)
- ROW_NUMBER()
- PARTITION BY
- Window Functions
- Subqueries
- UNION ALL
- CREATE VIEW
- CREATE INDEX
- PRAGMA Foreign Key Validation

### Project File

customer_kyc_data_quality_analysis.sql

### How to Run

Execute the SQL script using SQLite:

```bash
sqlite3 -bail -header -column customer_kyc_data_quality_analysis.db < customer_kyc_data_quality_analysis.sql
```

Verify customer KYC status:

```bash
sqlite3 -header -column customer_kyc_data_quality_analysis.db "SELECT kyc_status, COUNT(customer_id) AS total_customers FROM kyc_customers GROUP BY kyc_status;"
```

Verify data quality exceptions:

```bash
sqlite3 -header -column customer_kyc_data_quality_analysis.db "SELECT issue_type, COUNT(customer_id) AS total_exceptions FROM kyc_exceptions GROUP BY issue_type;"
```

Verify customer records with exceptions:

```bash
sqlite3 -header -column customer_kyc_data_quality_analysis.db "SELECT COUNT(DISTINCT customer_id) AS records_with_exceptions FROM kyc_exceptions;"
```

### Business Applications

- Banking and Financial Services
- Know Your Customer (KYC)
- Anti-Money Laundering (AML)
- Customer Due Diligence
- Financial Crime Compliance
- Data Quality Management
- Master Data Management
- Data Governance
- Financial Risk Management
- Banking Operations
- Compliance Reporting
- Business Intelligence
- Financial Data Analytics

### Disclaimer

This project uses synthetic customer data for educational and portfolio demonstration purposes.

The reporting date is 31 March 2026 to ensure reproducible analytical results.

The KYC rules, risk categories, format validation checks, and data completeness scoring methodology are simplified examples and are not intended to replace production banking compliance systems or regulatory requirements.

### Project Status

Version 1.0 - Initial implementation completed.

---

## Project 15: SQL Operational Risk & Incident Analysis

### Project Overview

This project demonstrates the application of SQL for operational risk management, incident monitoring, risk reporting, and internal control analysis within an enterprise environment.

The project simulates an operational risk management system using SQLite and demonstrates how structured data can support risk identification, incident tracking, financial impact analysis, and management decision-making.

### Technologies Used

- SQL
- SQLite
- Git
- GitHub
- Visual Studio Code
- GitHub Codespaces

### Project Objectives

- Analyze operational risk incidents.
- Monitor incident severity and resolution status.
- Identify unresolved operational risk incidents.
- Analyze financial losses associated with incidents.
- Monitor incident resolution timelines.
- Evaluate Service Level Agreement (SLA) breaches.
- Support internal control monitoring.
- Track remediation and corrective actions.
- Generate management-level risk reports.
- Validate database integrity.

### Key Business Applications

- Operational Risk Management
- Enterprise Risk Management (ERM)
- Banking and Financial Services
- Cybersecurity Risk Management
- IT Incident Management
- Governance, Risk and Compliance (GRC)
- Internal Control Monitoring
- Regulatory Compliance
- Risk and Compliance Reporting
- Business Process Improvement

### File Included

- `operational_risk_incident_analysis.sql`

### How to Run

Execute the SQL script using SQLite:

```bash
sqlite3 -bail -header -column operational_risk_incident_analysis.db < operational_risk_incident_analysis.sql
```

Verify incident status:

```bash
sqlite3 -header -column operational_risk_incident_analysis.db "SELECT incident_status, COUNT(*) AS total_incidents FROM risk_incidents GROUP BY incident_status;"
```

Validate database integrity:

```bash
sqlite3 -header -column operational_risk_incident_analysis.db "PRAGMA integrity_check; PRAGMA foreign_key_check;"
```

### Verified Results

| Metric | Result |
| --- | ---: |
| Total Incidents | 24 |
| Resolved Incidents | 21 |
| Open Incidents | 2 |
| In Progress Incidents | 1 |
| Resolution Rate | 87.50% |
| Database Integrity | Passed |
| Foreign Key Violations | 0 |

### SQL Concepts Demonstrated

- Relational Database Design
- Data Aggregation
- GROUP BY
- COUNT()
- SQL Views
- Database Integrity Validation
- Foreign Key Validation
- Risk Reporting
- Incident Status Analysis
- Management Information Reporting

### Skills Demonstrated

- SQL Data Analysis
- Operational Risk Analysis
- Incident Management
- Risk and Compliance Analytics
- Internal Control Monitoring
- Financial Impact Analysis
- SLA Monitoring
- Data Validation
- Management Reporting
- Analytical Problem Solving

### Project Status

Version 1.0 - Initial implementation completed.