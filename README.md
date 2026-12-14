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