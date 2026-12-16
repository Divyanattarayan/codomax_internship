-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis

-- Select Database
USE retail_business_analysis;

-- Display first 10 records
SELECT *
FROM superstore
LIMIT 10;

-- Count total records
SELECT COUNT(*) AS total_records
FROM superstore;

-- Check table structure
DESCRIBE superstore;

-- Display all table names
SHOW TABLES;