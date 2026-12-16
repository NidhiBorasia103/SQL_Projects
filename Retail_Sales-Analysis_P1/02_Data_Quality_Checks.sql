
-- Project Name : Retail Sales Analysis
-- File Name    : 02_Data_Quality_Checks.sql
-- Database     : SQL_Project_P1
-- Tool         : SQL Server Management Studio (SSMS)
-- Purpose      : Perform data quality checks
-- =====================================================

-- Select the project database

USE SQL_Project_P1;
GO


-- 1. CHECK TOTAL NUMBER OF RECORDS
-- Purpose: Find how many records exist in the dataset.

SELECT COUNT(*) AS TotalRows
FROM dbo.retail_sales;



-- 2. CHECK UNIQUE TRANSACTION IDs
-- Purpose: Compare total records with unique transaction IDs.

SELECT
    COUNT(*) AS TotalRows,
    COUNT(DISTINCT transactions_id) AS UniqueTransactions
FROM dbo.retail_sales;


-- 3. CHECK MISSING VALUES
-- Purpose: Count NULL values in each column.

SELECT
    COUNT(*) AS TotalRows,
    SUM(CASE WHEN transactions_id IS NULL THEN 1 ELSE 0 END) AS MissingTransactionID,
    SUM(CASE WHEN sale_date IS NULL THEN 1 ELSE 0 END) AS MissingSaleDate,
    SUM(CASE WHEN sale_time IS NULL THEN 1 ELSE 0 END) AS MissingSaleTime,
    SUM(CASE WHEN customer_id IS NULL THEN 1 ELSE 0 END) AS MissingCustomerID,
    SUM(CASE WHEN gender IS NULL THEN 1 ELSE 0 END) AS MissingGender,
    SUM(CASE WHEN age IS NULL THEN 1 ELSE 0 END) AS MissingAge,
    SUM(CASE WHEN category IS NULL THEN 1 ELSE 0 END) AS MissingCategory,
    SUM(CASE WHEN quantity IS NULL THEN 1 ELSE 0 END) AS MissingQuantity,
    SUM(CASE WHEN price_per_unit IS NULL THEN 1 ELSE 0 END) AS MissingPrice,
    SUM(CASE WHEN cogs IS NULL THEN 1 ELSE 0 END) AS MissingCOGS,
    SUM(CASE WHEN total_sale IS NULL THEN 1 ELSE 0 END) AS MissingTotalSale
FROM dbo.retail_sales;


-- 4. CHECK DUPLICATE TRANSACTION IDs
-- Purpose: Identify transaction IDs appearing more than once.

SELECT
    transactions_id,
    COUNT(*) AS DuplicateCount
FROM dbo.retail_sales
GROUP BY transactions_id
HAVING COUNT(*) > 1;


-- 5. CHECK INVALID NUMERIC VALUES
-- Purpose: Identify values that violate our data rules.

SELECT *
FROM dbo.retail_sales
WHERE age < 0
    OR quantity <= 0
    OR price_per_unit < 0
    OR cogs < 0
    OR total_sale < 0;


-- 6. VALIDATE TOTAL SALES CALCULATION
-- Purpose: Check whether quantity multiplied by price
-- matches the recorded total sale.

SELECT
    transactions_id,
    quantity,
    price_per_unit,
    total_sale,
    quantity * price_per_unit AS CalculatedSale
FROM dbo.retail_sales
WHERE ABS(total_sale - (quantity * price_per_unit)) > 0.01;



