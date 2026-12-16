-- Week 3: Business Data Analysis Using SQL
-- Project: Retail Business Analysis
-- Part 7: Business Analysis

USE retail_business_analysis;


-- 1. Find Total Business Sales

SELECT
    SUM(Sales) AS total_sales
FROM superstore;


-- 2. Find Total Business Profit

SELECT
    SUM(Profit) AS total_profit
FROM superstore;


-- 3. Find the Best Performing Region

SELECT
    Region,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


-- 4. Find the Most Profitable Category

SELECT
    Category,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Category
ORDER BY total_profit DESC;


-- 5. Find Top 10 Products by Sales

SELECT
    `Product Name`,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY `Product Name`
ORDER BY total_sales DESC
LIMIT 10;


-- 6. Find Top 10 Customers by Revenue

SELECT
    `Customer Name`,
    SUM(Sales) AS total_revenue
FROM superstore
GROUP BY `Customer Name`
ORDER BY total_revenue DESC
LIMIT 10;


-- 7. Find Sales by Segment

SELECT
    Segment,
    SUM(Sales) AS total_sales
FROM superstore
GROUP BY Segment
ORDER BY total_sales DESC;


-- 8. Find Monthly Sales

SELECT
    DATE_FORMAT(STR_TO_DATE(`Order Date`, '%m/%d/%Y'), '%Y-%m') AS sales_month,
    SUM(Sales) AS monthly_sales
FROM superstore
GROUP BY sales_month
ORDER BY sales_month;


-- 9. Find Products with Highest Profit

SELECT
    `Product Name`,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY `Product Name`
ORDER BY total_profit DESC
LIMIT 10;


-- 10. Find Products with Negative Profit

SELECT
    `Product Name`,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY `Product Name`
HAVING SUM(Profit) < 0
ORDER BY total_profit ASC
LIMIT 10;


-- 11. Find Sales and Profit by Region

SELECT
    Region,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit
FROM superstore
GROUP BY Region
ORDER BY total_sales DESC;


-- 12. Calculate Profit Margin by Category

SELECT
    Category,
    SUM(Sales) AS total_sales,
    SUM(Profit) AS total_profit,
    ROUND((SUM(Profit) / NULLIF(SUM(Sales), 0)) * 100, 2) AS profit_margin
FROM superstore
GROUP BY Category
ORDER BY profit_margin DESC;