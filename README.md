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