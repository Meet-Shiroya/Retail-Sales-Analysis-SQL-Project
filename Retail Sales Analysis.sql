CREATE TABLE retail_sales(
				transactions_id INT PRIMARY KEY,
				sale_date DATE,
				sale_time TIME,
				customer_id INT,
				gender VARCHAR(10),
				age INT,
				category VARCHAR(15),
				quantiy INT,
				price_per_unit FLOAT,
				cogs FLOAT,
				total_sale FLOAT
);
SELECT * FROM retail_sales;

-- Data Cleaning
SELECT COUNT(*) FROM retail_sales;

SELECT * FROM retail_sales 
WHERE 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL;

DELETE FROM retail_sales 
WHERE 
	transactions_id IS NULL
	OR
	sale_date IS NULL
	OR
	sale_time IS NULL
	OR
	customer_id IS NULL
	OR
	gender IS NULL
	OR
	age IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	category IS NULL
	OR
	quantiy IS NULL
	OR
	price_per_unit IS NULL
	OR
	cogs IS NULL
	OR
	total_sale IS NULL;

-- Data Exploration

-- How many sales we have?
SELECT
	COUNT(*) AS TOTAL_SALE
FROM
	RETAIL_SALES;
-- How many unique customers we have?
SELECT
	COUNT(DISTINCT CUSTOMER_ID) AS TOTAL_CUSTOMER
FROM
	RETAIL_SALES;
-- How many category we have?
SELECT DISTINCT
	CATEGORY AS TOTAL_CATEGORY
FROM
	RETAIL_SALES;

-- Data Analysis & Business Key Problems


-- Write a SQL query to retrieve all columns for sales made on '2022-11-05:
SELECT
	*
FROM
	RETAIL_SALES
WHERE
	SALE_DATE = '2022-11-05';

	
-- Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022:
SELECT
	*
FROM
	RETAIL_SALES
WHERE
	CATEGORY = 'Clothing'
	AND TO_CHAR(SALE_DATE, 'YYYY-MM') = '2022-11'
	AND QUANTIY>= 4;

	
-- Write a SQL query to calculate the total sales (total_sale) for each category.:
SELECT
	CATEGORY,
	SUM(TOTAL_SALE)
FROM
	RETAIL_SALES
GROUP BY
	CATEGORY;

	
-- Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.:
SELECT
	ROUND(AVG(AGE)) AS AVG_AGE
FROM
	RETAIL_SALES
WHERE
	CATEGORY = 'Beauty';

	
-- Write a SQL query to find all transactions where the total_sale is greater than 1000.:
SELECT
	*
FROM
	RETAIL_SALES
WHERE
	TOTAL_SALE > 1000;

	
-- Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.:
SELECT
	CATEGORY,
	GENDER,
	COUNT(*) AS TOTAL_TRANSACTION
FROM
	RETAIL_SALES
GROUP BY
	CATEGORY,
	GENDER ORDER BY
	1;

	
-- Write a SQL query to calculate the average sale for each month. Find out best selling month in each year:
SELECT 
       year,
       month,
    avg_sale
FROM 
(    
SELECT 
    EXTRACT(YEAR FROM sale_date) as year,
    EXTRACT(MONTH FROM sale_date) as month,
    AVG(total_sale) as avg_sale,
    RANK() OVER(PARTITION BY EXTRACT(YEAR FROM sale_date) ORDER BY AVG(total_sale) DESC) as rank
FROM retail_sales
GROUP BY 1, 2
) as t1
WHERE rank = 1
-- ORDER BY 1,3 DESC;


-- Write a SQL query to find the top 5 customers based on the highest total sales :
SELECT
	CUSTOMER_ID,
	SUM(TOTAL_SALE) AS TOTAL_SALES
FROM
	RETAIL_SALES
GROUP BY
	1
ORDER BY
	2 DESC LIMIT
	5;

	
-- Write a SQL query to find the number of unique customers who purchased items from each category.:
SELECT
	CATEGORY,
	COUNT(DISTINCT CUSTOMER_ID) AS CNT_UNIQUE_CS
FROM
	RETAIL_SALES
GROUP BY	1;


-- Write a SQL query to create each shift and number of orders (Example Morning <12, Afternoon Between 12 & 17, Evening >17):
WITH hourly_sale
AS(
SELECT *,
	CASE
		WHEN EXTRACT(HOUR FROM sale_time) < 12 THEN 'Morning'
		WHEN EXTRACT(HOUR FROM sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
		ELSE 'Eveing'
	END AS shift
FROM retail_sales
)
SELECT 
	shift,
	COUNT(*) AS total_orders
FROM hourly_sale
GROUP BY shift;










