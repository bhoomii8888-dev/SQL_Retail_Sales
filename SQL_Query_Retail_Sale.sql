# Sql Retail Sales Analysis

DROP TABLE IF EXISTS retail_sales;
CREATE TABLE retail_sales(
	transactions_id INT PRIMARY KEY,
	sale_date DATE,
    sale_time TIME,
    customer_id	INT,
    gender VARCHAR(15),
    age	INT,
    category VARCHAR(15),	
    quantity	INT,
    price_per_unit FLOAT,
    cogs FLOAT,
    total_sale FLOAT)
    
# data cleaning
SELECT *
FROM retail_sales;

SELECT COUNT(*)
FROM retail_sales;

SELECT *
FROM retail_sales
WHERE transactions_id IS NULL
	OR total_sale IS NULL
    OR sale_date IS NULL
    OR sale_time IS NULL
    OR customer_id IS NULL
    OR gender IS NULL
    OR age IS NULL
    OR category IS NULL 
    OR quantity IS NULL 
    OR price_per_unit IS NULL
    OR cogs IS NULL;

# data exploration

# How many Sales we have? 
SELECT COUNT(*) AS Total_sales
FROM retail_sales;

# How many unique Customer we have?
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

#How many categories we have ?
SELECT COUNT(DISTINCT category)AS Number_of_categories
FROM retail_sales;

## Data analysis and business key problems & answers
#Q1. Write query to retrieve all columns for sales made on '2022-11-05'
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';

#Q2. Write query to retrieve all transactions where category is 'Clothing' and quantity sold is more than 4 in the month of Nov-2022
SELECT*
FROM retail_sales
WHERE category = 'Clothing'
    AND
    date_format(sale_date,'%Y-%m')= '2022-11'
    AND 
    quantity >= 4;
    
#Q3 Write a query to calculate the total sales for each category.
SELECT category, 
	SUM(total_sale) AS net_sale, 
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;

#Q4. Write a query to find the average age of customers who purchased items from 'Beauty' category
SELECT category, 
	ROUND(AVG(age),1) AS average_age
FROM retail_sales
WHERE category = 'Beauty';

#Q5. Write a query to find all the transactions where total_sale is greater than 1000
SELECT *
FROM retail_sales
WHERE total_sale > '1000';

#Q6. Write a query to find the total number of transactions (transaction_id) made by each gender in each category 
SELECT category, 
	gender, 
    COUNT(*) AS Total_orders
FROM retail_sales
GROUP BY category,	
	gender
ORDER BY category ASC;

#Q7. Write a query to calculate the average sale for each month. Find out best selling in each year
WITH Ranked_sales AS (SELECT 
	YEAR(sale_date) AS Year,
    MONTH(sale_date) AS MONTH,
    ROUND(AVG(total_sale)) AS Average_Sales,
    RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) AS Rnk
FROM retail_sales
GROUP BY Year, Month)
SELECT *
FROM Ranked_sales
WHERE Rnk = 1;

#Q8. Write a query to find 5 customers based on the highest total sales
SELECT customer_id, 
	SUM(total_sale) AS Total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY total_sales DESC
LIMIT 5;

#Q9. Write a query to find the number of unique customers who purchased from each category 
SELECT 
	category,
    COUNT(DISTINCT customer_id) AS Total_Customers
FROM retail_sales
GROUP BY category;

#10. Write a query to create each shift and number of orders (Example Morning <=12, Afternoon Between 12 & 17, Evening >17)
WITH Hourly_sales AS (SELECT *,
	CASE 
		WHEN HOUR(sale_time)< 12 THEN 'Morning'
        WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
        ELSE 'Evening'
	END AS Shift 
FROM retail_sales)
SELECT shift, 
	COUNT(*) AS Total_orders
FROM Hourly_sales
GROUP BY shift;

#End of Project 





