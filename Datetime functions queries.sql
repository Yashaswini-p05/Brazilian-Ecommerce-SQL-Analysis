-- Find all orders placed in the year of 2018.--
SELECT
order_id,
order_purchase_timestamp
FROM orders_brazilian
WHERE YEAR(order_purchase_timestamp) =2018;
-------------------------------------------------------------------------------------------
/*Display:
 order_id , Purchase_Month 
Where Purchase_Month is the month number (1–12)*/
SELECT 
order_id,
MONTH(order_purchase_timestamp) AS Purchase_Month
FROM orders_brazilian;
-------------------------------------------------------------------------------------------
/*Display the month name instead of the month number.*/
SELECT
    order_id,
    DATENAME(MONTH, order_purchase_timestamp) AS Purchase_Month
FROM orders_brazilian;
----------------------------------------------------------------------------------------------
--Find the total number of orders placed in each month.---
SELECT 
COUNT(*) AS Total_Orders,
MONTH(order_purchase_timestamp) AS Purchase_month
FROM orders_brazilian
GROUP BY MONTH(order_purchase_timestamp)
ORDER BY MONTH(order_purchase_timestamp) ;
----------------------------------------------------------------------------------------------------
/* Find the total number of orders placed in each year.*/
SELECT 
COUNT(*) AS Total_Orders,
YEAR(order_purchase_timestamp) AS Purchase_year 
FROM orders_brazilian
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY Purchase_year;
--------------------------------------------------------------------------------------------------------
--For every delivered order, calculate how many days it took from purchase to delivery.--
SELECT 
     order_id,
     DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) AS Delivery_Days
FROM orders_brazilian
WHERE order_delivered_customer_date IS NOT NULL;
-----------------------------------------------------------------------------------------------------------------------
--Find all orders that took more than 10 days to be delivered.--
SELECT 
     order_id,
     DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) AS Delivery_Days
FROM orders_brazilian
WHERE DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) > 10;
----------------------------------------------------------------------------------------------------------------
--What is the average delivery time (in days) across all delivered orders?--
SELECT 
     AVG(DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date)) AS Avg_Delivery_Days
FROM orders_brazilian
WHERE order_delivered_customer_date IS NOT NULL;
--------------------------------------------------------------------------------------------------------
--Which month had the highest number of orders??--
SELECT TOP 1 
MONTH(order_purchase_timestamp) AS Purchase_month,
COUNT(*) AS Total_Orders
FROM orders_brazilian
GROUP BY MONTH(order_purchase_timestamp)
ORDER BY Total_Orders DESC;