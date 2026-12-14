# Retail Sales Analysis SQL Project

## Project Overview

- **Project Title**: Retail Sales Analysis
- **SQL Dialect**: MySQL
- **Source Script**: `SQL_Query_Retail_Sale.sql`
- **Author**: Bhoomi Sharma

This project demonstrates end-to-end retail sales analysis using SQL—covering table setup, null-value inspection, exploratory data analysis (EDA), and ten business-focused queries. It is structured to highlight practical data querying, aggregation, filtering, and window functions for analytics and business operations roles.

## Objectives

1. **Set Up the Sales Table**: Recreate the `retail_sales` table cleanly with appropriate data types and a primary key
2. **Inspect Missing Data**: Identify any records containing `NULL` values across transaction, customer, category, or sales columns.
3. **Explore the Dataset**: Check total sales volume, unique customer count, and distinct product categories.
4. **Solve Business Questions**: Answer ten practical retail questions covering dates, categories, customer demographics, top spenders, peak months, and order shifts.

## Project Structure

### 1. Database Setup

The script starts by dropping any existing `retail_sales` table and creating a fresh table for transaction records:

```sql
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
    total_sale FLOAT
);
```

### 2. Data Exploration & Cleaning

Before answering business questions, the script inspects the loaded records, checks for NULL values across all columns, and runs baseline counts:

```sql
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

-- How many sales records exist?
SELECT COUNT(*) AS Total_sales
FROM retail_sales;

-- How many unique customers exist?
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM retail_sales;

-- How many categories exist?
SELECT COUNT(DISTINCT category) AS Number_of_categories
FROM retail_sales;
```

### 3. Data Analysis & Findings

The following SQL queries were developed to answer specific business questions:

1. **Write a SQL query to retrieve all columns for sales made on '2022-11-05**:
```sql
SELECT *
FROM retail_sales
WHERE sale_date = '2022-11-05';
```

2. **Write a SQL query to retrieve all transactions where the category is 'Clothing' and the quantity sold is more than 4 in the month of Nov-2022**:
```sql
SELECT 
  *
FROM retail_sales
WHERE 
    category = 'Clothing'
    AND 
    DATE_FORMAT(sale_date, 'YYYY-MM') = '2022-11'
    AND
    quantity >= 4;
```

3. **Write a SQL query to calculate total sales (net_sale) and order volume (total_orders) for each category:**
```sql
SELECT category, 
	SUM(total_sale) AS net_sale, 
    COUNT(*) AS total_orders
FROM retail_sales
GROUP BY category;
```

4. **Write a SQL query to find the average age of customers who purchased items from the 'Beauty' category.**:
```sql
SELECT
    ROUND(AVG(age), 2) as avg_age
FROM retail_sales
WHERE category = 'Beauty'
```

5. **Write a SQL query to find all transactions where the total_sale is greater than 1000.**:
```sql
SELECT * FROM retail_sales
WHERE total_sale > 1000
```

6. **Write a SQL query to find the total number of transactions (transaction_id) made by each gender in each category.**:
```sql
SELECT category, 
	gender, 
    COUNT(*) AS Total_orders
FROM retail_sales
GROUP BY category,	
	gender
ORDER BY category ASC;
```

7. **Write a SQL query to calculate the average sale for each month. Find out best selling month in each year**:
```sql
WITH Ranked_sales AS (
    SELECT 
        YEAR(sale_date) AS Year,
        MONTH(sale_date) AS MONTH,
        ROUND(AVG(total_sale)) AS Average_Sales,
        RANK() OVER(PARTITION BY YEAR(sale_date) ORDER BY AVG(total_sale) DESC) AS Rnk
    FROM retail_sales
    GROUP BY Year, Month
)
SELECT *
FROM Ranked_sales
WHERE Rnk = 1;
```

8. **Write a SQL query to find the top 5 customers based on the highest total sales :**
```sql
SELECT customer_id, 
	SUM(total_sale) AS Total_sales
FROM retail_sales
GROUP BY customer_id
ORDER BY Total_sales DESC
LIMIT 5;
```

9. **Write a SQL query to find the number of unique customers who purchased items from each category.**:
```sql
SELECT 
    category,    
    COUNT(DISTINCT customer_id) as cnt_unique_cs
FROM retail_sales
GROUP BY category
```

10. **Write a SQL query to group orders into shifts (Morning < 12, Afternoon 12–17, Evening > 17) and count Total_orders per shift**:
```sql
WITH Hourly_sales AS (
    SELECT *,
        CASE 
            WHEN HOUR(sale_time) < 12 THEN 'Morning'
            WHEN HOUR(sale_time) BETWEEN 12 AND 17 THEN 'Afternoon'
            ELSE 'Evening'
        END AS Shift 
    FROM retail_sales
)
SELECT shift, 
	COUNT(*) AS Total_orders
FROM Hourly_sales
GROUP BY shift;
```

## Key Takeaways & Highlights

- **Data Quality & Exploration**: Verifies row counts, customer uniqueness, category counts, and any missing fields before aggregating metrics.

- **Category & Demographic Breakdown**: Compares order counts, unique buyers, gender split, and average customer age across product lines.

- **Time & Spending Patterns**: Highlights high-value orders (total_sale > 1000), top-spending customers, monthly peak performance via window ranking (RANK()), and shift-wise order distribution (CASE + CTE).

## How to Use

1. **Clone the repository** to your local machine.

2. **Load the dataset** into your SQL environment and run SQL_Query_Retail_Sale.sql to create the retail_sales table, inspect nulls, and execute all ten queries.

3. **Add your own extensions**, such as profit margin calculations (total_sale - cogs) or exportable summary views.

## Connect With Me

**Name**: Bhoomi Sharma

**LinkedIn**:https://www.linkedin.com/in/bhoomi-sharma-0455b1426


Thank you for your support, and I look forward to connecting with you!
