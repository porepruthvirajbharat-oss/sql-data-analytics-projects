-- PROJECT 1: SQL SALES DATA ANALYSIS
-- Sample data for educational purposes

-- Create sales table
CREATE TABLE IF NOT EXISTS sales (
    sale_id INTEGER PRIMARY KEY,
    sale_date DATE,
    product_name TEXT,
    category TEXT,
    quantity INTEGER,
    unit_price REAL
);

-- Insert sample sales records
INSERT INTO sales VALUES
(1, '2026-01-05', 'Laptop', 'Electronics', 2, 55000),
(2, '2026-01-10', 'Mouse', 'Accessories', 10, 800),
(3, '2026-02-03', 'Keyboard', 'Accessories', 5, 1500),
(4, '2026-02-15', 'Monitor', 'Electronics', 3, 12000),
(5, '2026-03-01', 'Laptop', 'Electronics', 1, 55000),
(6, '2026-03-12', 'Mouse', 'Accessories', 15, 800),
(7, '2026-04-08', 'Monitor', 'Electronics', 2, 12000),
(8, '2026-04-20', 'Keyboard', 'Accessories', 8, 1500);

-- 1. View all sales
SELECT * FROM sales;

-- 2. Calculate total revenue
SELECT
    SUM(quantity * unit_price) AS total_revenue
FROM sales;

-- 3. Revenue by product
SELECT
    product_name,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY product_name
ORDER BY revenue DESC;

-- 4. Revenue by category
SELECT
    category,
    SUM(quantity * unit_price) AS revenue
FROM sales
GROUP BY category;

-- 5. Monthly revenue analysis
SELECT
    strftime('%Y-%m', sale_date) AS month,
    SUM(quantity * unit_price) AS monthly_revenue
FROM sales
GROUP BY strftime('%Y-%m', sale_date)
ORDER BY month;