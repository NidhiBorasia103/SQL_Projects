-- SQL Retail Sales Analysis

CREATE DATABASE SQL_Project_P1;
-- Create TABLE

CREATE TABLE retail_sales

            (
                transactions_id INT PRIMARY KEY,	
                sale_date DATE,	 
                sale_time TIME,	
                customer_id	INT,
                gender	VARCHAR(15),
                age	INT,
                category VARCHAR(15),	
                quantity	INT,
                price_per_unit FLOAT,	
                cogs	FLOAT,
                total_sale FLOAT
            );

-- just making sure that it has 2000 Rows

SELECT Count(*) AS totalrows
FROM retail_sales;

-- data Cleaning
-- checking for NULL values in each column

SELECT * FROM retail_sales
WHERE transactions_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL 
OR customer_id IS NULL
OR    gender IS NULL
OR    age IS NULL
OR    category IS NULL
OR    quantity IS NULL
OR    price_per_unit IS NULL
OR    cogs IS NULL
OR    total_sale IS NULL

-- delete Null values

DELETE FROM retail_sales
WHERE transactions_id IS NULL
OR sale_date IS NULL
OR sale_time IS NULL 
OR customer_id IS NULL
OR    gender IS NULL
OR    age IS NULL
OR    category IS NULL
OR    quantity IS NULL
OR    price_per_unit IS NULL
OR    cogs IS NULL
OR    total_sale IS NULL


SELECT COUNT(*) AS Rows_With_Null
FROM dbo.retail_sales

-- data exploration
-- How many sales we have -

SELECT COUNT(*) As totalSales
FROM retail_sales;

-- How many unique customers we have

SELECT COUNT(DISTINCT customer_id) AS totalCustomers
FROM retail_sales

-- How many unique categories we have

SELECT COUNT(DISTINCT category) AS totalCategory
FROM retail_sales

-- data analysis & Business Key problems & Answers

-- My Analysis & Findings

-- Q1. Write  a SQL Query to retrive all columns for sales mode on '2022-11-05'

 SELECT *
 FROM retail_sales
 WHERE sale_date = '2022-11-05'

/* Q.2 Write a SQL query to retrieve all transactions where the category is 
'Clothing' and the quantity sold is more than 2 in the month of Nov-2022 */


SELECT *
FROM retail_sales
WHERE category = 'Clothing'
    AND sale_date >= '2022-11-01'
    AND sale_date < '2022-12-01'
    AND quantity > 2;

-- Q.3 Write a SQL query to calculate the total sales (total_sale) for each category.

SELECT
category,
SUM(total_sale) AS totalsales,
COUNT(*) AS total_order
FROM retail_sales
GROUP BY category

-- Q.4 Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.

SELECT
ROUND(AVG(age), 2) AS avgAge
FROM retail_sales
WHERE category = 'Beauty'

-- Q.5 Write a SQL query to find all transactions where the total_sale is greater than 1000.

SELECT * FROM retail_sales
WHERE
total_sale > 1000

-- Q.6 Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.

SELECT 
category,
gender,
COUNT(transactions_id) AS totaltransaction 
FROM retail_sales
GROUP BY category , gender
;
-- Q.7 Write a SQL query to calculate the average sale for each month. Find out best selling month in each year

WITH MonthlySales AS
(
SELECT
    YEAR(sale_date) AS each_year,
    MONTH(sale_date) AS each_month,
    AVG(total_sale) AS avgsales
    FROM retail_sales
    GROUP BY YEAR(sale_date), MONTH(sale_date)
    ),

RankedSales AS
(
SELECT *,
RANK() OVER(
PARTITION BY each_year
ORDER BY avgsales DESC
) AS sales_rank
FROM MonthlySales
)

SELECT each_year ,
each_month ,
avgsales
FROM RankedSales
WHERE sales_rank = 1
ORDER BY each_year;

-- Q.8 Write a SQL query to find the top 5 customers based on the highest total sales 

SELECT 
TOP 5
customer_id,
SUM(total_sale) AS totalsales
FROM retail_sales
GROUP BY customer_id
ORDER BY totalsales DESC

-- Q.9 Write a SQL query to find the number of unique customers who purchased items from each category.


SELECT
category,
COUNT (DISTINCT customer_id)
FROM
retail_sales
GROUP BY category;

-- Q.10 Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17)

WITH hourlySale 
AS 
(
SELECT *,
CASE 
    WHEN DATEPART(HOUR , sale_time) < 12 THEN 'Morning'
    WHEN DATEPART(HOUR, sale_time) BETWEEN 12 AND 17 THEN 'Afternoon' 
    ELSE 'Evening' 
END as Shift
FROM retail_sales
)
SELECT
shift,
COUNT(*) AS totalorders
FROM hourlySale
GROUP BY Shift
ORDER BY totalorders DESC;

-- End of Project







