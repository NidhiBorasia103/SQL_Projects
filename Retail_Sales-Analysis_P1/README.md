# Retail Sales Analysis | SQL Server

## Project Overview

This project explores retail sales data using Microsoft SQL Server to identify sales trends, evaluate product category performance, and understand customer purchasing patterns.

The goal is to demonstrate practical SQL skills by cleaning and validating data, performing exploratory data analysis (EDA), answering business questions, and translating query results into meaningful business insights.

**Database:** `SQL_Project_P1`  
**Table:** `dbo.retail_sales`  
**Tools:** Microsoft SQL Server, SQL Server Management Studio (SSMS), GitHub

## Business Objectives

- Assess overall retail sales performance.
- Identify the highest-revenue product categories.
- Analyze monthly and yearly sales trends.
- Understand purchasing patterns across customer demographics.
- Evaluate sales performance by gender and time of day.
- Identify high-value transactions and customers.
- Calculate revenue contribution and year-over-year growth.

## Dataset Description

The dataset contains retail transaction records with information about sales, customers, product categories, and transaction dates.

| Column | Description |
|---|---|
| transactions_id | Unique transaction identifier |
| sale_date | Date of the transaction |
| sale_time | Time of the transaction |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of items purchased |
| price_per_unit | Selling price per item |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

**Data preparation summary:**
- Original dataset: 2,000 records.
- Records retained after removing incomplete records: 1,987.
- Incomplete records removed: 13.
- Final dataset contains no NULL values.
- Transaction IDs were checked for duplicates and established as the primary key.
- Date range: January 1, 2022 – December 31, 2023.

## Project Structure

```text
Retail_Sales-Analysis_P1/
│
├── 01_Retail_Sales_Analysis.sql
├── 02_Data_Quality_Checks.sql
├── 03_Exploratory_Data_Analysis.sql
├── README.md
└── SQL - Retail Sales Analysis_utf .csv
```

## SQL Analysis

### 1. Main Retail Sales Analysis

The main SQL analysis covers business questions such as:

- Retrieve transactions for a specific date.
- Identify clothing transactions with quantities greater than two.
- Calculate total sales by product category.
- Find the average age of customers purchasing beauty products.
- Identify transactions exceeding a specified sales amount.
- Analyze transaction counts by gender and category.
- Identify the best-performing month based on average transaction value.
- Find the top five customers by total sales.
- Calculate unique customers by product category.
- Group transactions into morning, afternoon, and evening shifts.

### 2. Data Quality Checks

Data quality checks were performed to improve the reliability of the analysis.

The checks included:

- Identifying missing values.
- Checking for duplicate transaction IDs.
- Validating numeric values such as age, quantity, selling price, COGS, and total sales.
- Checking whether total sales matched quantity multiplied by price per unit.
- Establishing a primary key on `transactions_id`.

The final table passed the checks performed, with no missing values, duplicate transaction IDs, invalid numeric values, or sales calculation mismatches detected.

### 3. Exploratory Data Analysis (EDA)

Additional analysis was performed to explore the dataset in more detail.

Key areas included:

- Overall sales performance.
- Sales by product category.
- Monthly and yearly revenue trends.
- Year-over-year revenue growth.
- Sales by gender and age group.
- Sales by gender and product category.
- Top customers by revenue and average transaction value.
- Sales performance by time of day.
- Quantity sold and average selling price by category.
- Daily sales performance.
- Revenue contribution by product category.
- Highest and lowest revenue months.
- Cumulative monthly revenue.
- Transactions above the overall average transaction value.

## Key Business Insights

The following insights were identified from the SQL analysis:

### Overall Performance

- Total revenue was **$908,230**.
- The dataset contained **1,987 transactions**.
- A total of **4,995 items** were sold.
- Average transaction value was approximately **$457.09**.

### Product Category Performance

| Category | Revenue | Revenue Contribution |
|---|---:|---:|
| Electronics | $311,445 | 34.29% |
| Clothing | $309,995 | 34.13% |
| Beauty | $286,790 | 31.58% |

- Electronics generated the highest revenue.
- Clothing recorded the highest quantity sold, with 1,780 items.
- Beauty had the highest average selling price per unit.
- Revenue was distributed relatively evenly across the three categories.

### Yearly Sales Performance

| Year | Transactions | Revenue |
|---|---:|---:|
| 2022 | 966 | $449,335 |
| 2023 | 1,021 | $458,895 |

- Revenue increased by **$9,560 (2.13%)** in 2023 compared with 2022.
- Transaction volume also increased.
- Average transaction value decreased from approximately $465.15 to $449.46.

### Customer Analysis

- Female customers generated $463,110 in revenue.
- Male customers generated $445,120 in revenue.
- Customers aged 50 and above contributed the highest total revenue among the age groups analyzed.
- Customers under 20 had the highest average transaction value, but the lowest total revenue among the age groups.

### Sales Timing

- Evening transactions generated the highest revenue at $390,065.
- Afternoon transactions generated the lowest total revenue at $79,400.
- Afternoon transactions had the highest average transaction value.

### Monthly Trends

- December 2022 recorded the highest monthly revenue at $71,880.
- February 2022 recorded the lowest monthly revenue at $16,110.
- September to December showed relatively strong revenue in both years.

## SQL Skills Demonstrated

- SELECT, WHERE, ORDER BY
- GROUP BY and HAVING
- Aggregate functions: SUM, AVG, COUNT, MIN, MAX
- CASE statements
- Date functions: YEAR, MONTH, DATEPART
- Common Table Expressions (CTEs)
- Window functions: RANK, LAG, SUM OVER
- Subqueries
- Data cleaning and validation
- Primary key constraints
- Business analysis and interpretation

## How to Run the Project

1. Install Microsoft SQL Server and SQL Server Management Studio (SSMS).
2. Clone or download this GitHub repository.
3. Open SSMS and connect to your SQL Server instance.
4. Create the database named `SQL_Project_P1`.
5. Import the provided CSV file into a table named `dbo.retail_sales`, using the column definitions documented in the project.
6. Execute the SQL files in the following order:
   - `01_Retail_Sales_Analysis.sql`
   - `02_Data_Quality_Checks.sql`
   - `03_Exploratory_Data_Analysis.sql`
7. Review the query results and business insights.

## Conclusion

This project demonstrates how SQL can be used to prepare, validate, explore, and analyze retail transaction data.

Through data quality checks and exploratory analysis, the project identifies important patterns in revenue, product categories, customer demographics, and transaction timing.

The project strengthened practical SQL skills and demonstrated how data analysis can support business understanding and data-driven decision-making.
