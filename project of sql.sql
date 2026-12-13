--====================================================
--1. CREATE TABLE 
--====================================================

DROP TABLE IF EXISTS retail_sales;

CREATE TABLE retail_sales
(
	transaction_id INT PRIMARY KEY,
	sale_date DATE,
	sale_time TIME,
	customer_id INT,
	GENDER VARCHAR(15),
	age INT,
	category VARCHAR(15),
	price_per_unit FLOAT,
	quantity INT,
	coags FLOAT,
	total_sale FLOAT
);

select*from retail_sales;


--====================================================
--2. DATA CLEANING
--====================================================

-- checks records containing NULL values

SELECT*from retail_sales
WHERE transaction_id IS NULL
OR sale_date is NULL
OR sale_time is NULL
OR customer_id is NULL
OR gender is NULL
OR age is NULL
OR category is NULL
OR quantity is NULL
OR price_per_unit is NULL
OR coags is NULL
OR total_sale is NULL;

--DELETE rows containing NULL calues or blank strings in text columns

DELETE from retail_sales
WHERE transaction_id IS NULL
OR sale_date is NULL
OR sale_time is NULL
OR customer_id is NULL
OR gender is NULL
OR age is NULL
OR category is NULL
OR quantity is NULL
OR price_per_unit is NULL
OR coags is NULL
OR total_sale is NULL;

select*from retail_sales;

--Replace M with Male and F with Female

SELECT DISTINCT gender
FROM retail_sales;

UPDATE retail_sales 
SET gender ='Male'
WHERE gender='M';

UPDATE retail_sales 
SET gender ='Female'
WHERE gender='F';

select*from retail_sales;

--=========================================
--3. DATA ANALYSIS & BUSINESS QUESTIONS
--=========================================


--Q1. Retrive all columns for sales made on November 5,2022.
SELECT * FROM retail_sales 
	WHERE sale_date = '2022-11-05';


--Q2. Retrive all tranctions where the category is
-- Clothing,quantity sold is greater than 2,
-- and the tranction occured in November 2022.

SELECT * FROM retail_sales 
	WHERE category = 'clothing'
	AND quantity>2
	AND sale_date >'2022-11-01'
	AND sale_date <'2022-12-01'
	ORDER BY quantity asc;


--Q3. Calculate total sales revenue and the total number of transactions for each product category

SELECT DISTINCT category FROM retail_sales;

SELECT category,
	SUM(total_sale) AS net_sales,
	COUNT(transaction_id) AS total_orders
		FROM retail_sales
		GROUP BY category;

--Q4. Find the average age of customers who purchased products from the beauty caategory

SELECT 
	ROUND(AVG(age),2) AS avg_customer_age
	FROM retail_sales
	WHERE category='Beauty';


--Q5.Retrive all transactions where total sales exceeded 1000

SELECT *FROM retail_sales
	WHERE total_sale>1000
	ORDER BY total_sale DESC;


--Q6. Calculate the total number of transactions made by each gender in each product category

SELECT 
	gender,
	category,
	COUNT (transaction_id) AS number_of_tranctions
	FROM retail_sales
	GROUP BY gender,category;


--Q7. Calculate total monthly sales for each year and identify the best-selling month in each year.

WITH monthly_sales AS(
	SELECT 
	EXTRACT (YEAR FROM sale_date) AS year,
	EXTRACT (MONTH FROM sale_date )AS month,
	SUM(TOTAL_SALE) AS total_sales,
	RANK() OVER (PARTITION BY EXTRACT (YEAR FROM sale_date)ORDER BY SUM (total_sale)DESC
	)AS rnk
	FROM retail_sales
	GROUP BY year,month
	)
	SELECT * FROM 
	monthly_sales
	WHERE rnk=1

--Q8. Identify the top 5 customers based on their highest total sales.

SELECT 
	customer_id,
	SUM(total_sale) AS total_sales
	FROM retail_sales
	GROUP BY customer_id
	ORDER BY total_sales DESC
	LIMIT 5;

--Q9. Calculate the number of unique customers who purchased products from each category.

SELECT 
	category,
	COUNT(DISTINCT customer_id) AS unique_customers
	FROM retail_sales 
	GROUP BY category
	ORDER BY unique_customers DESC;

--Q10. Categorize tranctions into Morning,Afternoon,and Evening shifts and count the orders in each shift .
--Afternoon: 12:00 PM to before 6:00 PM 
--Evening: 6:00 PM onward

SELECT 
	CASE 
		WHEN sale_time<'12:00:00' THEN 'MORNING'
		WHEN sale_time<'18:00:00' THEN 'AFTERNOON'
		ELSE 'EVENING'
		END AS shift,
		COUNT(*) AS total_orders
			FROM retail_sales
			GROUP BY shift
			ORDER BY total_orders DESC;
		









