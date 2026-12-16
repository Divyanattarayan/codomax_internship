-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis
-- Part 5: Aggregate Functions

USE retail_business_analysis;


-- 1. Calculate Total Sales
SELECT SUM(Sales) AS total_sales
FROM superstore;


-- 2. Calculate Total Profit
SELECT SUM(Profit) AS total_profit
FROM superstore;


-- 3. Calculate Average Sales
SELECT AVG(Sales) AS average_sales
FROM superstore;


-- 4. Count Total Orders
SELECT COUNT(*) AS total_orders
FROM superstore;


-- 5. Find Highest Sales
SELECT MAX(Sales) AS highest_sales
FROM superstore;


-- 6. Find Lowest Sales
SELECT MIN(Sales) AS lowest_sales
FROM superstore;


-- 7. Calculate Sales by Region
SELECT
    Region,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Region;


-- 8. Calculate Profit by Region
SELECT
    Region,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region;


-- 9. Calculate Sales by Category
SELECT
    Category,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category;


-- 10. Calculate Profit by Category
SELECT
    Category,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category;


-- 11. Calculate Sales by Segment
SELECT
    Segment,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Segment;


-- 12. Find Categories with Total Sales Greater Than 100000
SELECT
    Category,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Category
HAVING SUM(Sales) > 100000;


-- 13. Find Regions with Average Sales Greater Than 200
SELECT
    Region,
    AVG(Sales) AS average_sales
FROM superstore
GROUP BY Region
HAVING AVG(Sales) > 200;


-- 14. Find Total Quantity Sold by Category
SELECT
    Category,
    SUM(Quantity) AS total_quantity
FROM superstore
GROUP BY Category;