-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis
-- Part 6: JOIN Operations

USE retail_business_analysis;


-- 1. Create Customers Table

CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_city VARCHAR(100)
);


-- 2. Insert Sample Customer Data

INSERT IGNORE INTO customers VALUES
('C001', 'Chennai'),
('C002', 'Coimbatore'),
('C003', 'Madurai'),
('C004', 'Salem'),
('C005', 'Trichy');


-- 3. Display Customers Table

SELECT * FROM customers;


-- 4. INNER JOIN

SELECT
    s.`Customer ID`,
    s.`Customer Name`,
    s.Sales,
    c.customer_city
FROM superstore s
INNER JOIN customers c
ON s.`Customer ID` = c.customer_id;


-- 5. LEFT JOIN

SELECT
    s.`Customer ID`,
    s.`Customer Name`,
    c.customer_city
FROM superstore s
LEFT JOIN customers c
ON s.`Customer ID` = c.customer_id;


-- 6. RIGHT JOIN

SELECT
    s.`Customer ID`,
    s.`Customer Name`,
    c.customer_city
FROM superstore s
RIGHT JOIN customers c
ON s.`Customer ID` = c.customer_id;


-- 7. Find Customers Without Matching City Information

SELECT
    s.`Customer ID`,
    s.`Customer Name`
FROM superstore s
LEFT JOIN customers c
ON s.`Customer ID` = c.customer_id
WHERE c.customer_id IS NULL;