# Retail Sales Analysis | SQL Server Project

**A SQL-based analysis of retail sales data to uncover revenue trends, customer purchasing patterns, and product category performance.**

## 1. Project Overview

This project focuses on analyzing retail transaction data using **Microsoft SQL Server** to understand business performance and identify meaningful sales insights.

The analysis covers the complete data analysis workflow, including database creation, data cleaning, data quality validation, exploratory data analysis (EDA), and business-driven SQL queries.

The goal is to demonstrate how SQL can be used to transform raw retail transaction data into useful information that supports business decisions.

| Project Detail | Description |
|---|---|
| Project Name | Retail Sales Analysis |
| Database | SQL_Project_P1 |
| Table | dbo.retail_sales |
| Database Tool | Microsoft SQL Server |
| Query Editor | SQL Server Management Studio (SSMS) |
| Version Control | Git and GitHub |
| Analysis Period | January 2022 – December 2023 |
| Dataset Size | 1,987 cleaned transactions |

## 2. Business Objectives

The project aims to answer important business questions:

- How much revenue did the business generate?
- Which product categories generated the highest revenue?
- How did sales performance change between 2022 and 2023?
- Which months had the highest and lowest sales?
- How do purchasing patterns differ across customer age groups and genders?
- What time of day generates the most revenue?
- Who are the highest-spending customers?
- What percentage of total revenue comes from each product category?
- Which transactions performed above the average transaction value?

## 3. Dataset Description

The dataset contains retail transaction records with customer information, product categories, quantities, prices, and sales amounts.

### Dataset Columns

| Column | Description |
|---|---|
| transactions_id | Unique identifier for each transaction |
| sale_date | Date of the transaction |
| sale_time | Time of the transaction |
| customer_id | Unique customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of items purchased |
| price_per_unit | Selling price per item |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

### Data Preparation

The original dataset contained **2,000 records**.

During data preparation:

- Identified records containing missing values.
- Removed 13 incomplete records.
- Retained 1,987 complete transaction records.
- Checked for duplicate transaction IDs.
- Validated numeric fields, including age, quantity, price, COGS, and total sales.
- Checked whether total sales matched quantity multiplied by price per unit.
- Established `transactions_id` as the primary key.

The final dataset contained 1,987 records with no NULL values or duplicate transaction IDs.

## 4. Project Structure

The project is organized into three SQL scripts, one dataset, and this documentation file.

```text
Retail_Sales-Analysis_P1/
│
├── 01_Retail_Sales_Analysis.sql
│
├── 02_Data_Quality_Checks.sql
│
├── 03_Exploratory_Data_Analysis.sql
│
├── SQL - Retail Sales Analysis_utf .csv
│
└── README.md
```

### SQL Files Explained

**01_Retail_Sales_Analysis.sql**

Contains the initial database setup, table creation, data cleaning, data exploration, and 10 business questions.

**02_Data_Quality_Checks.sql**

Contains validation queries to check missing values, duplicate transactions, invalid numeric values, and sales calculation inconsistencies.

**03_Exploratory_Data_Analysis.sql**

Contains additional exploratory analysis, including monthly and yearly sales trends, revenue growth, customer analysis, category performance, cumulative revenue, and high-value transactions.

## 5. SQL Analysis and Business Questions

The project uses SQL queries to answer business questions in several areas.

### A. Database Setup and Data Cleaning

- Created the `SQL_Project_P1` database.
- Created the `retail_sales` table.
- Imported the retail sales dataset.
- Identified and removed incomplete records.
- Checked the number of records and unique customers.
- Identified the available product categories.

### B. Product and Category Analysis

- Calculated total revenue by product category.
- Identified the category with the highest revenue.
- Compared quantities sold across categories.
- Calculated average, minimum, and maximum selling prices.
- Measured each category's contribution to total revenue.
- Analyzed category performance by customer gender.

### C. Sales Trend Analysis

- Analyzed monthly revenue for 2022 and 2023.
- Compared yearly sales performance.
- Calculated year-over-year revenue growth.
- Identified the highest and lowest revenue months.
- Analyzed daily sales performance.
- Calculated average monthly transaction values.
- Calculated cumulative monthly revenue.

### D. Customer Analysis

- Analyzed sales by gender.
- Grouped customers into age ranges.
- Identified top customers by total revenue.
- Identified customers with the highest average transaction values.
- Compared customer purchasing patterns across product categories.

### E. Transaction and Time Analysis

- Identified transactions above the overall average sale.
- Analyzed sales by morning, afternoon, evening, and night.
- Compared transaction counts, quantities, revenue, and average transaction values across time periods.

## 6. Key Business Insights

The following findings are based on the SQL query results.

### Overall Sales Performance

| Metric | Result |
|---|---:|
| Total Transactions | 1,987 |
| Total Items Sold | 4,995 |
| Total Revenue | $908,230 |
| Average Transaction Value | $457.09 |
| Minimum Transaction Value | $25 |
| Maximum Transaction Value | $2,000 |

The business generated $908,230 in revenue across 1,987 transactions during the two-year analysis period.

### Product Category Performance

| Category | Transactions | Items Sold | Revenue |
|---|---:|---:|---:|
| Electronics | 678 | 1,682 | $311,445 |
| Clothing | 698 | 1,780 | $309,995 |
| Beauty | 611 | 1,533 | $286,790 |

**Key findings:**

- Electronics generated the highest revenue at $311,445.
- Clothing recorded the highest number of transactions and items sold.
- Beauty had the highest average selling price per unit.
- Revenue was relatively evenly distributed across the three categories.

### Revenue Contribution by Category

| Category | Revenue Contribution |
|---|---:|
| Electronics | 34.29% |
| Clothing | 34.13% |
| Beauty | 31.58% |

Electronics contributed the largest share of total revenue, although Clothing was close behind, with a difference of only $1,450 in revenue.

### Yearly Sales Performance

| Metric | 2022 | 2023 |
|---|---:|---:|
| Transactions | 966 | 1,021 |
| Items Sold | 2,441 | 2,554 |
| Revenue | $449,335 | $458,895 |
| Average Transaction Value | $465.15 | $449.46 |

**Key findings:**

- Revenue increased by $9,560 in 2023.
- Year-over-year revenue growth was approximately 2.13%.
- Transaction volume increased by 55 transactions.
- Average transaction value decreased from $465.15 to $449.46.

This indicates that revenue increased alongside transaction volume, even though the average transaction value declined.

### Monthly Sales Trends

- December 2022 recorded the highest monthly revenue at $71,880.
- September 2023 recorded the highest monthly revenue in 2023 at $67,560.
- February 2022 recorded the lowest monthly revenue at $16,110.
- September through December showed relatively strong revenue in both years.

These results suggest a possible seasonal sales pattern that could be investigated further with additional years of data.

### Customer Demographics

**Gender analysis:**

| Gender | Transactions | Items Purchased | Revenue |
|---|---:|---:|---:|
| Female | 1,012 | 2,573 | $463,110 |
| Male | 975 | 2,422 | $445,120 |

Female customers generated $17,990 more revenue than male customers. However, the average transaction values were very similar.

**Age group analysis:**

| Age Group | Transactions | Revenue |
|---|---:|---:|
| 50 and above | 663 | $282,845 |
| 20–29 | 418 | $194,140 |
| 30–39 | 381 | $192,560 |
| 40–49 | 443 | $186,655 |
| Under 20 | 82 | $52,030 |

Customers aged 50 and above contributed the highest total revenue.

Customers under 20 had the highest average transaction value, approximately $634.51, but this group also had the fewest transactions.

### Sales by Time of Day

| Time Period | Transactions | Revenue |
|---|---:|---:|
| Evening | 862 | $390,065 |
| Morning | 548 | $256,410 |
| Night | 413 | $182,355 |
| Afternoon | 164 | $79,400 |

**Key findings:**

- Evening generated the highest revenue.
- Afternoon generated the lowest total revenue.
- Afternoon had the highest average transaction value, approximately $484.15.

This analysis can help businesses investigate staffing and promotional opportunities across different time periods.

### Customer Spending Analysis

- Customer 34 had the highest average transaction value among the top 10 customers analyzed, at approximately $1,366.67.
- Customer 65 generated the highest total revenue within that top 10 average-transaction-value group, with $9,320.
- The analysis also identified transactions with sales amounts above the overall average transaction value.

## 7. SQL Concepts and Technical Skills

The project demonstrates practical SQL skills used in data analysis.

| SQL Concept | Application |
|---|---|
| SELECT and WHERE | Retrieving and filtering records |
| ORDER BY | Sorting query results |
| GROUP BY | Grouping sales by categories and customers |
| Aggregate Functions | SUM, AVG, COUNT, MIN, MAX |
| HAVING | Filtering grouped results |
| CASE Statements | Creating age groups and time periods |
| Date Functions | YEAR, MONTH, DATEPART |
| CTEs | Organizing complex queries |
| Window Functions | RANK, LAG, SUM OVER |
| Subqueries | Comparing transactions against overall averages |
| Data Validation | Checking duplicates, NULL values, and calculation accuracy |
| Primary Key | Enforcing transaction ID uniqueness |

## 8. Business Recommendations

Based on the findings, the following areas could be explored by the business:

1. **Focus on strong product categories:** Electronics and Clothing generate a similar share of revenue. The business could evaluate inventory and promotional opportunities in both categories.

2. **Investigate evening sales:** Evening generates the highest revenue and transaction volume. Reviewing staffing and inventory availability during this period could help maintain service levels.

3. **Investigate lower-revenue periods:** February 2022 and afternoon transactions had relatively low revenue. Targeted promotions could be tested to understand whether demand can be improved.

4. **Understand customer segments:** Customers aged 50 and above contributed the highest total revenue. Further analysis could explore their product preferences and purchasing frequency.

5. **Monitor average transaction value:** Revenue increased in 2023, but average transaction value declined. Monitoring this metric can help identify changes in customer spending.

These are opportunities for further investigation rather than proven causes of the observed results.

## 9. How to Run This Project

### Requirements

- Microsoft SQL Server
- SQL Server Management Studio (SSMS)
- Git (optional, for cloning the repository)

### Steps

1. Clone or download this GitHub repository.
2. Open SQL Server Management Studio.
3. Connect to your SQL Server instance.
4. Open the main SQL analysis script.
5. Create the `SQL_Project_P1` database and `retail_sales` table.
6. Import the provided CSV dataset into `dbo.retail_sales`.
7. Execute the SQL scripts in this order:

   - `01_Retail_Sales_Analysis.sql`
   - `02_Data_Quality_Checks.sql`
   - `03_Exploratory_Data_Analysis.sql`

8. Review the query results and business insights.

**Note:** The main SQL script contains the database and table creation statements. The CSV must be imported into the created table before running the analysis queries.

## 10. Project Limitations and Future Improvements

This project uses two years of retail transaction data and focuses primarily on descriptive sales analysis.

Possible future improvements include:

- Creating an interactive Power BI dashboard.
- Performing deeper customer segmentation.
- Analyzing product-level performance if product details become available.
- Comparing profitability using revenue and cost data.
- Exploring seasonal patterns with additional years of data.
- Adding more advanced customer retention and purchasing-frequency analysis.

## 11. Conclusion

This project demonstrates how SQL can be used to clean, validate, explore, and analyze retail sales data.

By analyzing revenue, product categories, customer demographics, transaction timing, and sales trends, the project highlights how raw transaction data can be converted into meaningful business insights.

It also demonstrates practical experience with SQL Server, data quality checks, exploratory data analysis, aggregate functions, CTEs, subqueries, and window functions.

**The project represents a practical step toward developing the SQL and analytical skills required for a Data Analyst role.**
