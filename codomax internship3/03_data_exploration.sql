-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis
-- Part 3: Data Exploration

-- 1. Select the database
USE retail_business_analysis;

-- 2. Display first 10 records
SELECT *
FROM superstore
LIMIT 10;

-- 3. Count total records
SELECT COUNT(*) AS total_records
FROM superstore;

-- 4. Check all column names and data types
DESCRIBE superstore;

-- 5. Find unique regions
SELECT DISTINCT Region
FROM superstore;

-- 6. Find unique product categories
SELECT DISTINCT Category
FROM superstore;

-- 7. Display sales from highest to lowest
SELECT *
FROM superstore
ORDER BY Sales DESC
LIMIT 10;

-- 8. Find orders with sales greater than 500
SELECT *
FROM superstore
WHERE Sales > 500
LIMIT 10;

-- 9. Find orders from the West region
SELECT *
FROM superstore
WHERE Region = 'West';

-- 10. Find the total number of unique customers
SELECT COUNT(DISTINCT `Customer ID`) AS unique_customers
FROM superstore;

-- 11. Find records with missing values in important columns
SELECT *
FROM superstore
WHERE Sales IS NULL
   OR Region IS NULL
   OR Category IS NULL;