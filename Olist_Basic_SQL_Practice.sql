--Find total number of customers--

SELECT COUNT(*) AS Total_Customers
FROM olist_customers_dataset;


----------------------------------------------------------------------------------------------------------------------------------------------------
/*Find the total revenue*/

SELECT 
SUM(payment_value)
FROM orderpayments_brazilian
  
----------------------------------------------------------------------------------------------------------------------------------------------------
/* Find Unique Customers from the dataset */

SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset;

--------------------------------------------------------------------------------------------------------------------------------------------------
--Which states are present in the dataset?--

SELECT DISTINCT customer_state
FROM olist_customers_dataset;

-------------------------------------------------------------------------------------------------------------------------------------------------
--How many customers belong to each state?--

SELECT customer_state,COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_state;

-----------------------------------------------------------------------------------------------------------------------------------------------------------
--Which are the Top 10 states with highest number of unique customers??--

SELECT TOP 10 customer_state,COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_state
ORDER BY  unique_customers DESC;

------------------------------------------------------------------------------------------------------------------------------------------------------------------
--Which are the Top 10 cities with highest number of unique customers??--

SELECT TOP 10 customer_city,COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_city
ORDER BY  unique_customers DESC;

-----------------------------------------------------------------------------------------------------------------------------------------------------------------
--Show all the customers who belong to the state SP--

SELECT customer_unique_id,customer_state
FROM olist_customers_dataset
WHERE customer_state='SP';

--------------------------------------------------------------------------------------------------------------------------------------------------------------------
-- Show only customers from city sao paulo--

SELECT customer_unique_id,customer_city
FROM olist_customers_dataset
WHERE customer_city='sao paulo';
--------------------------------------------------------------------------------------------------------------------------------------------------
--How many unique cities are there in each state??---

SELECT customer_state,COUNT(DISTINCT customer_city) AS unique_city
FROM olist_customers_dataset
GROUP BY customer_state;

------------------------------------------------------------------------------------------------------------------------------------------------------------
--Which states have more than 5000 unique customers??--

SELECT customer_state,COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_state
HAVING COUNT(DISTINCT customer_unique_id) > 5000
ORDER BY  unique_customers DESC;

---------------------------------------------------------------------------------------------------------------------------------------------------------------
--Find the states that have fewer than 1000 unique customers--

SELECT customer_state,COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM olist_customers_dataset
GROUP BY customer_state
HAVING COUNT(DISTINCT customer_unique_id) < 1000
ORDER BY  unique_customers DESC;


--Learned Group By,COUNT(DISTINCT..),ORDER BY ,TOP, WHERE,HAVING


