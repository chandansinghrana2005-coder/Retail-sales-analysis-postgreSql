# Retail Sales Analysis Using PostgreSQL

## 1. Project Overview
This project focuses on analyzing retail sales data using PostgreSQL. The objective is to explore sales performance, customer purchasing patterns, product categories, monthly sales trends, and transaction activity throughout the day.

SQL queries are used to clean the dataset, perform analysis, and extract meaningful business insights.

## 2. Project Objectives
- Analyze sales performance across different product categories.
- Identify customer purchasing patterns.
- Calculate total sales and transaction counts.
- Find the highest-spending customers.
- Identify the best-selling month in each year.
- Analyze transactions based on time of day.
- Clean and prepare the dataset for analysis.

## 3. Tools Used
- **PostgreSQL** – Database management and SQL analysis.
- **pgAdmin 4** – Database interface and query execution.

## 4. Dataset Description
The dataset contains retail transaction records stored in the `retail_sales` table.

It includes 11 columns:

| Column | Description |
|---|---|
| transaction_id | Unique transaction ID |
| sale_date | Date of transaction |
| sale_time | Time of transaction |
| customer_id | Unique customer ID |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| price_per_unit | Price per unit |
| quantity | Quantity purchased |
| cogs | Cost of goods sold |
| total_sale | Total transaction amount |

**Product Categories:** Electronics, Clothing, Beauty.

## 5. Data Cleaning and Preparation
The following steps were performed:

1. Created the retail sales table.
2. Inspected the dataset using SELECT queries.
3. Checked for missing values using IS NULL.
4. Removed records containing NULL values in the selected fields.
5. Checked distinct values in the gender column.
6. Standardized gender values from M to Male and F to Female.
7. Reviewed the cleaned dataset.
8. Checked for duplicate transaction IDs.

## 6. SQL Concepts Used
- CREATE TABLE
- SELECT
- WHERE
- AND
- IS NULL
- DISTINCT
- UPDATE
- DELETE
- GROUP BY
- HAVING
- ORDER BY
- LIMIT
- COUNT()
- SUM()
- AVG()
- COUNT(DISTINCT)
- ROUND()
- EXTRACT()
- CASE WHEN
- Common Table Expressions (CTEs)
- RANK()
- PARTITION BY

## 7. Business Questions Solved

1. Retrieve all transactions made on November 5, 2022.
2. Find Clothing category transactions where the quantity sold is greater than 2 during November 2022.
3. Calculate total sales and total transactions for each product category.
4. Find the average age of customers purchasing products from the Beauty category.
5. Identify transactions where the total sale amount is greater than or equal to 1,000.
6. Calculate the number of transactions made by each gender in each category.
7. Identify the best-selling month in each year.
8. Find the top 5 customers based on total sales.
9. Calculate the number of unique customers in each product category.
10. Analyze transactions based on Morning, Afternoon, and Evening shifts.

## 8. Key Findings

### Category-wise Sales
| Category | Total Sales |
|---|---:|
| Electronics | 313,810 |
| Clothing | 311,070 |
| Beauty | 286,840 |

- Electronics generated the highest sales.

### Customer Analysis
- Average age of Beauty category customers: **40.39 years**.
- Customer 3 was the highest-spending customer, with total sales of **38,440**.
- Clothing had the highest number of unique customers (149).

### Monthly Sales Analysis
- December was the best-selling month in both years.
- December 2022 sales: **72,880**.
- December 2023 sales: **69,145**.

### Shift-wise Transactions
| Shift | Transactions |
|---|---:|
| Evening | 1,062 |
| Morning | 558 |
| Afternoon | 377 |

- Evening recorded the highest number of transactions.

### Gender-wise Analysis
- Female customers made 354 Electronics transactions.
- Male customers made 353 Clothing transactions.

## 9. Business Value
The analysis can help businesses:

- Understand which product categories generate higher revenue.
- Identify valuable customers and purchasing patterns.
- Understand monthly sales trends.
- Analyze transaction activity across different shifts.
- Support sales planning and marketing decisions.

## 10. Conclusion
This project demonstrates how PostgreSQL can be used to clean, analyze, and extract insights from retail sales data.

Through SQL queries, the project identifies category-wise sales performance, customer purchasing patterns, top customers, monthly sales trends, and shift-wise transaction activity.

It also demonstrates practical knowledge of SQL concepts, including filtering, aggregation, grouping, CTEs, and window functions.

## Author
Chandan Singh Rana.
