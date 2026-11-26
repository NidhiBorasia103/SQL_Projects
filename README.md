# Retail Sales Analysis using SQL Server

## 📌 Project Overview

**Project Title:** Retail Sales Analysis  
**Project Level:** Beginner  
**Database:** SQL_Project_P1  
**Tools Used:** Microsoft SQL Server, SQL Server Management Studio (SSMS)

This project focuses on analyzing retail sales data using SQL Server. The objective is to explore sales transactions, clean the dataset, perform exploratory data analysis (EDA), and answer business-related questions to identify useful insights.

The project demonstrates SQL skills commonly used by Data Analysts for data exploration, data cleaning, aggregation, and business analysis.

## 🎯 Project Objectives

- Create and set up a retail sales database.
- Import and explore retail sales data.
- Identify and remove records containing NULL values.
- Perform exploratory data analysis.
- Analyze sales performance across different product categories.
- Understand customer purchasing behavior.
- Identify monthly sales trends and customer spending patterns.
- Answer business questions using SQL queries.

## 🛠️ Tools & Technologies

- **Microsoft SQL Server:** Database management system.
- **SQL Server Management Studio (SSMS):** Writing and executing SQL queries.
- **SQL:** Data cleaning, filtering, aggregation, and analysis.
- **GitHub:** Project documentation and version control.

## 📂 Dataset Information

The project uses a retail sales dataset containing 2,000 original transaction records.

The dataset includes the following columns:

| Column | Description |
|---|---|
| transactions_id | Unique transaction identifier |
| sale_date | Date of the transaction |
| sale_time | Time of the transaction |
| customer_id | Unique customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of products purchased |
| price_per_unit | Price per unit |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

**Dataset:** `retail_sales.csv`

## 🗄️ Database Setup

The project uses a database named `SQL_Project_P1` and a table named `retail_sales`.

The table contains transaction details, customer information, product categories, and sales amounts.

## 🧹 Data Cleaning

Data cleaning was performed to improve data quality and consistency.

The following steps were completed:

- Checked the total number of records.
- Identified unique customers and product categories.
- Checked all columns for NULL values.
- Removed records containing missing values.

**Data Cleaning Summary:**

- Original records: 2,000
- Records removed: 13
- Remaining records: 1,987

The cleaned dataset was used for further analysis.

## 📊 Business Questions & SQL Analysis

The following business questions were answered using SQL queries:

### 1. Retrieve all sales made on November 5, 2022

Identify all transactions that occurred on a specific date.

### 2. Find Clothing transactions with a quantity greater than 4 in November 2022

Analyze clothing purchases with quantities exceeding four units during November 2022.

### 3. Calculate total sales for each product category

Compare sales performance across different product categories using SUM() and GROUP BY.

### 4. Calculate the average age of customers purchasing Beauty products

Understand the average age of customers purchasing products in the Beauty category.

### 5. Find transactions with total sales greater than $1,000

Identify high-value sales transactions.

### 6. Calculate the number of transactions by gender and product category

Analyze purchasing activity across customer genders and product categories.

### 7. Find the month with the highest average sale in each year

Calculate monthly average sales and use CTEs and window functions to identify the highest-performing month in each year.

### 8. Identify the top 5 customers based on total sales

Find the five customers who generated the highest total sales.

### 9. Calculate the number of unique customers in each product category

Understand customer distribution across product categories using COUNT(DISTINCT).

### 10. Categorize sales into Morning, Afternoon, and Evening shifts

Use CASE statements and date functions to categorize transactions based on sale time and calculate the number of orders in each shift.

## 📚 SQL Concepts Demonstrated

This project demonstrates the following SQL concepts:

- SELECT and DISTINCT
- WHERE and ORDER BY
- GROUP BY and HAVING
- Aggregate functions: SUM(), AVG(), COUNT()
- ROUND()
- Date functions: YEAR(), MONTH(), DATEPART()
- CASE statements
- Common Table Expressions (CTEs)
- Window functions: RANK()
- PARTITION BY
- COUNT(DISTINCT)
- Data cleaning using NULL checks
- Filtering and sorting data

## 💡 Key Business Insights

The analysis explores several aspects of retail business performance:

- **Sales Performance:** Compare total sales across product categories.
- **Customer Demographics:** Explore customer age and gender distributions.
- **Customer Behavior:** Identify top-spending customers and category preferences.
- **Sales Trends:** Examine monthly average sales and identify peak-performing months.
- **High-Value Transactions:** Identify purchases exceeding $1,000.
- **Sales Timing:** Understand order distribution across different shifts.

## 📁 Project Structure

```text
Retail-Sales-Analysis/
│
├── README.md
├── Retail_Sales_Analysis.sql
└── retail_sales.csv
```

## ▶️ How to Run This Project

1. Install Microsoft SQL Server and SQL Server Management Studio (SSMS).
2. Download or clone this repository.
3. Open SSMS and create a database named `SQL_Project_P1`.
4. Import the `retail_sales.csv` dataset into a table named `retail_sales`.
5. Open `Retail_Sales_Analysis.sql` in SSMS.
6. Select the `SQL_Project_P1` database.
7. Execute the SQL queries to explore and analyze the dataset.

## 📝 Conclusion

This project provided practical experience in using SQL Server for retail sales analysis. It strengthened my understanding of SQL queries, data cleaning, exploratory data analysis, aggregate functions, CTEs, and window functions.

Through this project, I gained hands-on experience in transforming raw retail sales data into meaningful business insights and developing analytical skills relevant to Data Analyst roles.


**Project Category:** SQL / Data Analytics  
**Database Platform:** Microsoft SQL Server