
-- Project Name : Retail Sales Analysis
-- File Name    : 03_Exploratory_Data_Analysis.sql
-- Database     : SQL_Project_P1
-- Tool         : SQL Server Management Studio (SSMS)
-- Purpose      : Explore the retail sales dataset


USE SQL_Project_P1;
GO

-- 1. Overall Sales Summary

SELECT
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsSold,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue,
    MIN(total_sale) AS MinimumSale,
    MAX(total_sale) AS MaximumSale
FROM dbo.retail_sales;

-- 2. Sales Performance by Product Category
-- Which product category generates the highest revenue?

SELECT
    category,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalQuantitySold,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageSale
FROM dbo.retail_sales
GROUP BY category
ORDER BY TotalRevenue DESC;

-- 3. Monthly Sales Trend
-- How much revenue did the business generate each month?

SELECT
    YEAR(sale_date) AS SalesYear,
    MONTH(sale_date) AS SalesMonth,
    SUM(total_sale) AS MonthlyRevenue,
    COUNT(*) AS TotalTransactions
FROM dbo.retail_sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    SalesYear,
    SalesMonth;

-- 5. Year-over-Year Revenue Growth

WITH YearlySales AS 
(
SELECT
YEAR(sale_date) AS SalesYear,
SUM(total_sale) AS TotalRevenue
FROM dbo.retail_sales
GROUP BY YEAR(sale_date)
)
SELECT
SalesYear,
TotalRevenue,
LAG(TotalRevenue) OVER (ORDER BY SalesYear) AS PreviousYearRevenue,
TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY SalesYear)  AS RevenueDifference,
    ROUND(
    (TotalRevenue - LAG(TotalRevenue) OVER (ORDER BY SalesYear)) * 100 /
    NULLIF(LAG(TotalRevenue) OVER (ORDER BY SalesYear) , 0),2
          )
FROM YearlySales
ORDER BY SalesYear

-- Which gender contributes more to retail sales revenue?
-- 6. Sales Analysis by Gender

SELECT
    gender,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsPurchased,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
GROUP BY gender
ORDER BY TotalRevenue DESC;

-- 7. Sales Analysis by Age Group

SELECT
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age >= 50 THEN '50 and above'
    END AS AgeGroup,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsPurchased,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
WHERE age IS NOT NULL
GROUP BY
    CASE
        WHEN age < 20 THEN 'Under 20'
        WHEN age BETWEEN 20 AND 29 THEN '20-29'
        WHEN age BETWEEN 30 AND 39 THEN '30-39'
        WHEN age BETWEEN 40 AND 49 THEN '40-49'
        WHEN age >= 50 THEN '50 and above'
    END
ORDER BY TotalRevenue DESC;

-- Do female and male customers spend differently across product categories?
-- 8. Sales Analysis by Gender and Product Category

-- 8. Sales Analysis by Gender and Product Category
-- Which product categories generate the most revenue from each gender?

SELECT
    gender,
    category,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsPurchased,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
GROUP BY
    gender,
    category
ORDER BY
    gender,
    TotalRevenue DESC;

-- 9. Top 10 Customers by Revenue
-- Which customers contribute the most revenue?

SELECT TOP 10
    customer_id,
 
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsPurchased,
    SUM(total_sale) AS TotalRevenue
FROM dbo.retail_sales
GROUP BY customer_id
ORDER BY TotalRevenue DESC;

-- 10. Sales Analysis by Time of Day
-- Which time period generates the highest revenue?

SELECT
    CASE
        WHEN DATEPART(HOUR, sale_time) BETWEEN 5 AND 11
            THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 16
            THEN 'Afternoon'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 17 AND 20
            THEN 'Evening'
        ELSE 'Night'
    END AS TimePeriod,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsSold,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
GROUP BY
    CASE
        WHEN DATEPART(HOUR, sale_time) BETWEEN 5 AND 11
            THEN 'Morning'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 16
            THEN 'Afternoon'
        WHEN DATEPART(HOUR, sale_time) BETWEEN 17 AND 20
            THEN 'Evening'
        ELSE 'Night'
    END
ORDER BY TotalRevenue DESC;

-- 11. Quantity Sold by Product Category
-- Which product category sells the most items?

SELECT
    category,
    SUM(quantity) AS TotalItemsSold,
    COUNT(*) AS TotalTransactions,
    SUM(total_sale) AS TotalRevenue
FROM dbo.retail_sales
GROUP BY category
ORDER BY TotalItemsSold DESC;

-- 12. Average Selling Price by Product Category
-- Which category has the highest average selling price per item?

SELECT
    category,
    AVG(price_per_unit) AS AverageSellingPrice,
    MIN(price_per_unit) AS MinimumSellingPrice,
    MAX(price_per_unit) AS MaximumSellingPrice
FROM dbo.retail_sales
GROUP BY category
ORDER BY AverageSellingPrice DESC;

-- 13. Daily Sales Performance
-- Which dates generated the highest revenue?

SELECT TOP 10
    sale_date,
    COUNT(*) AS TotalTransactions,
    SUM(quantity) AS TotalItemsSold,
    SUM(total_sale) AS DailyRevenue
FROM dbo.retail_sales
GROUP BY sale_date
ORDER BY DailyRevenue DESC;

-- 14. Average Daily Revenue
-- What is the average revenue generated per day?

WITH DailySales AS
(
    SELECT
        sale_date,
        SUM(total_sale) AS DailyRevenue
    FROM dbo.retail_sales
    GROUP BY sale_date
)
SELECT
    COUNT(*) AS TotalSalesDays,
    SUM(DailyRevenue) AS TotalRevenue,
    AVG(DailyRevenue) AS AverageDailyRevenue,
    MIN(DailyRevenue) AS LowestDailyRevenue,
    MAX(DailyRevenue) AS HighestDailyRevenue
FROM DailySales;

-- 15. Monthly Average Transaction Value
-- How does average customer spending change each month?

SELECT
    YEAR(sale_date) AS SalesYear,
    MONTH(sale_date) AS SalesMonth,
    COUNT(*) AS TotalTransactions,
    SUM(total_sale) AS MonthlyRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
GROUP BY
    YEAR(sale_date),
    MONTH(sale_date)
ORDER BY
    SalesYear,
    SalesMonth;

-- 16. Revenue Contribution by Product Category
-- What percentage of total revenue comes from each category?

SELECT
    category,
    SUM(total_sale) AS CategoryRevenue,
    ROUND(
        SUM(total_sale) * 100.0 /
        (SELECT SUM(total_sale) FROM dbo.retail_sales),
        2
    ) AS RevenuePercentage
FROM dbo.retail_sales
GROUP BY category
ORDER BY RevenuePercentage DESC;

-- 17. Top 10 Customers by Average Transaction Value
-- Which customers spend the most on average per transaction?

SELECT TOP 10
    customer_id,
    COUNT(*) AS TotalTransactions,
    SUM(total_sale) AS TotalRevenue,
    AVG(total_sale) AS AverageTransactionValue
FROM dbo.retail_sales
GROUP BY customer_id
ORDER BY AverageTransactionValue DESC;


-- 18. Highest and Lowest Revenue Months
-- Which months generate the highest and lowest revenue?

;WITH MonthlySales AS
(
    SELECT
        YEAR(sale_date) AS SalesYear,
        MONTH(sale_date) AS SalesMonth,
        SUM(total_sale) AS MonthlyRevenue
    FROM dbo.retail_sales
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
),
RankedMonths AS
(
    SELECT
        SalesYear,
        SalesMonth,
        MonthlyRevenue,
        RANK() OVER (ORDER BY MonthlyRevenue DESC) AS HighestRevenueRank,
        RANK() OVER (ORDER BY MonthlyRevenue ASC) AS LowestRevenueRank
    FROM MonthlySales
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    HighestRevenueRank,
    LowestRevenueRank
FROM RankedMonths
WHERE HighestRevenueRank = 1
   OR LowestRevenueRank = 1
ORDER BY MonthlyRevenue DESC;

-- 19. Cumulative Monthly Revenue
-- How does total revenue accumulate over time?

;WITH MonthlySales AS
(
    SELECT
        YEAR(sale_date) AS SalesYear,
        MONTH(sale_date) AS SalesMonth,
        SUM(total_sale) AS MonthlyRevenue
    FROM dbo.retail_sales
    GROUP BY
        YEAR(sale_date),
        MONTH(sale_date)
)
SELECT
    SalesYear,
    SalesMonth,
    MonthlyRevenue,
    SUM(MonthlyRevenue) OVER
    (
        ORDER BY SalesYear, SalesMonth
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS CumulativeRevenue
FROM MonthlySales
ORDER BY SalesYear, SalesMonth;

-- 20. Transactions Above Overall Average Sale
-- Which transactions have a sale amount greater than the overall average?

SELECT
    transactions_id,
    sale_date,
    customer_id,
    category,
    total_sale
FROM dbo.retail_sales
WHERE total_sale >
(
    SELECT AVG(total_sale)
    FROM dbo.retail_sales
)
ORDER BY total_sale DESC;