-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis
-- Part 4: Basic SQL Queries

USE retail_business_analysis;

-- 1. Display all customer names
SELECT `Customer Name`
FROM superstore;

-- 2. Display orders from the Central region
SELECT *
FROM superstore
WHERE Region = 'Central';

-- 3. Display orders with sales greater than 500
SELECT *
FROM superstore
WHERE Sales > 500;

-- 4. Display orders with profit greater than 100
SELECT *
FROM superstore
WHERE Profit > 100;

-- 5. Display orders from the Technology category
SELECT *
FROM superstore
WHERE Category = 'Technology';

-- 6. Display orders with sales between 100 and 500
SELECT *
FROM superstore
WHERE Sales BETWEEN 100 AND 500;

-- 7. Display orders from the East or West region
SELECT *
FROM superstore
WHERE Region IN ('East', 'West');

-- 8. Display orders where the category is not Furniture
SELECT *
FROM superstore
WHERE Category <> 'Furniture';

-- 9. Display customer names starting with A
SELECT *
FROM superstore
WHERE `Customer Name` LIKE 'A%';

-- 10. Display the top 10 highest-profit orders
SELECT *
FROM superstore
ORDER BY Profit DESC
LIMIT 10;

-- 11. Display the 10 lowest-sales orders
SELECT *
FROM superstore
ORDER BY Sales ASC
LIMIT 10;

-- 12. Display orders with discounts greater than 20%
SELECT *
FROM superstore
WHERE Discount > 0.20;