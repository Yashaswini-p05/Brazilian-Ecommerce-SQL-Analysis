/* Find every customerr's city along with their order_id*/
SELECT c.customer_city,o.order_id
FROM customers_brazilian AS c
LEFT JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id;

-------------------------------------------------------------------------------------------------
/*Show Customer Name/ID,Order ID,Order Purchase Timestamp*/
SELECT c.customer_id,o.order_id,order_purchase_timestamp
FROM customers_brazilian AS c
INNER JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id;

----------------------------------------------------------------------------------------------------
/* Find total number of orders placed from each state.*/
SELECT customer_state,COUNT(DISTINCT o.order_id) AS unique_orders
FROM customers_brazilian AS c
FULL JOIN orders_brazilian AS o
ON c.customer_id=o.customer_id 
GROUP BY customer_state;

------------------------------------------------------------------------------------------------------
/*Find orders with no reviews.*/
SELECT o.order_id
FROM orders_brazilian AS o
Left JOIN reviews_dataset AS r
ON o.order_id=r.order_id
WHERE review_comment_message IS NULL;
---------------------------------------------------------------------------------------------------------
/*  Find Top 10 cities with highest number of orders */
SELECT TOP 10 c.customer_city,COUNT(DISTINCT o.order_id) AS total_orders
FROM customers_brazilian AS c
LEFT JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_city
ORDER BY  total_orders DESC;
----------------------------------------------------------------------------------------------------------
/*Find the Top 10 customers who spent the most money.*/
SELECT TOP 10  c.customer_id,c.customer_city,c.customer_state,SUM(p.payment_value) AS Total_Spent
FROM customers_brazilian AS c
INNER JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id
INNER JOIN orderpayments_brazilian AS p
ON o.order_id = p.order_id
GROUP BY c.customer_id,c.customer_city,c.customer_state
ORDER BY Total_Spent DESC;
-------------------------------------------------------------------------------------------------------------------------
/*  Find which 5 states generated the highest total sales revenue?*/
SELECT TOP 5 c.customer_state,SUM(p.payment_value) AS Total_Sales
FROM customers_brazilian AS c
INNER JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id
INNER JOIN orderpayments_brazilian AS p
ON o.order_id = p.order_id
GROUP BY c.customer_state
ORDER BY Total_Sales DESC;
------------------------------------------------------------------------------------------------------------------------------------
/* Find which payment type has the highest average payment value?*/
SELECT payment_type,AVG(payment_value) AS Average_payment_value
FROM orderpayments_brazilian
GROUP BY payment_type
ORDER BY Average_payment_value DESC;
--------------------------------------------------------------------------------------------------
/* Find customers who have placed more than one order*/
SELECT c.customer_unique_id,c.customer_city,COUNT(o.order_id) AS Number_of_orders
FROM customers_brazilian AS c
INNER JOIN orders_brazilian AS o
ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id,c.customer_city
HAVING COUNT(o.order_id) > 1
ORDER BY Number_of_orders;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*Create a single list of all unique cities where the company has either customers or sellers.*/
SELECT c.customer_city
FROM customers_brazilian AS c
UNION 
SELECT s.seller_city
FROM olist_sellers_dataset AS s;
--------------------------------------------------------------------------------------------------------------------------------
/*"Don't remove duplicates. I want to see every customer city and seller city exactly as they appear."*/
SELECT c.customer_city
FROM customers_brazilian AS c
UNION ALL
SELECT s.seller_city
FROM olist_sellers_dataset AS s;
--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
/* Show cities where we have customers but no sellers.*/
SELECT c.customer_city
FROM customers_brazilian AS c
EXCEPT
SELECT s.seller_city
FROM olist_sellers_dataset AS s;
----------------------------------------------------------------------------------------------------------------------------------------------------------------------
/*Show cities where the company has both customers and sellers.*/
SELECT c.customer_city
FROM customers_brazilian AS c
INTERSECT
SELECT s.seller_city
FROM olist_sellers_dataset AS s;