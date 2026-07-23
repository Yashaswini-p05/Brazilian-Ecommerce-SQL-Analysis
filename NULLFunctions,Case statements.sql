--How many orders belong to each order status?--
SELECT
COUNT(*) AS Total_orders,
order_status
FROM orders_brazilian
GROUP BY order_status;
-----------------------------------------------------------------------------------------------
--Convert statuses into business-friendly categories.--
SELECT 
order_id,
order_status,
CASE order_status
    WHEN 'delivered' THEN 'Successful'
    WHEN 'canceled' THEN 'Failed'
    WHEN 'unavailable' THEN 'Failed'
    ELSE 'Processing'
END Status_Category
FROM orders_brazilian
ORDER BY order_id;
-------------------------------------------------------------------------------------------------
--For every delivered order, calculate the delivery time and classify it.--
SELECT 
order_id,
 DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) AS Delivery_Days,
 order_status,
 CASE 
     WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) <= 5 THEN 'Fast'
     WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) between 6 and 10 THEN 'Normal'
     WHEN DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date) >=10 THEN 'Slow'
END
FROM orders_brazilian
WHERE order_status='delivered';
------------------------------------------------------------------------------------------------------------
--How many orders were placed in each month?--
SELECT 
COUNT(*) AS Total_Orders,
MONTH(order_purchase_timestamp) AS Purchase_month
FROM orders_brazilian
GROUP BY MONTH(order_purchase_timestamp)
ORDER BY MONTH(order_purchase_timestamp);
-----------------------------------------------------------------------------------------------------
--How many orders were placed each year?--
SELECT 
COUNT(*) AS Total_Orders,
YEAR(order_purchase_timestamp) AS Purchase_year 
FROM orders_brazilian
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY Purchase_year;
-------------------------------------------------------------------------------------------------
/*Write one query that returns:

| Purchase_Year | Purchase_Month | Total_Orders |*/
SELECT 
COUNT(*) AS Total_Orders,
YEAR(order_purchase_timestamp) AS Purchase_year ,
DATENAME(month,order_purchase_timestamp) AS Purchase_month
FROM orders_brazilian
GROUP BY YEAR(order_purchase_timestamp),DATENAME(month,order_purchase_timestamp)
ORDER BY Purchase_year,Purchase_month;
----------------------------------------------------------------------------------------------------------------------------------------
--Show the average delivery time for each month.--
SELECT 
DATENAME(month,order_purchase_timestamp),
MONTH(order_purchase_timestamp),
AVG(DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date)) AS Avg_Delivery_Days
FROM orders_brazilian
WHERE order_status='delivered'
GROUP BY DATENAME(month,order_purchase_timestamp),MONTH(order_purchase_timestamp)
ORDER BY MONTH(order_purchase_timestamp);
-----------------------------------------------------------------------------------------------------------------------------------------------
--For each month, how many orders were Fast, Normal, and Slow?
SELECT
    DATENAME(MONTH, order_purchase_timestamp) AS Purchase_Month,
    COUNT(
        CASE
            WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) <= 5THEN 1
        END
    ) AS Fast_Orders,
    COUNT(
        CASE
            WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) BETWEEN 6 AND 10
            THEN 1
        END
    ) AS Normal_Orders,
    COUNT(
        CASE
            WHEN DATEDIFF(DAY, order_purchase_timestamp, order_delivered_customer_date) > 10
            THEN 1
        END
    ) AS Slow_Orders

FROM orders_brazilian
WHERE order_status = 'delivered'
GROUP BY MONTH(order_purchase_timestamp),DATENAME(MONTH, order_purchase_timestamp)
ORDER BY MONTH(order_purchase_timestamp);
----------------------------------------------------------------------------------------
/*Some orders have not been delivered yet.
Instead of displaying NULL, show:
Not Delivered Yet*/
SELECT 
order_id,
ISNULL(CONVERT(VARCHAR(30),order_delivered_customer_date), 'Not Yet Delivered') Delivery_Status
FROM orders_brazilian;
-----------------------------------------------------------------------------------------------------------------------
/*Instead of displaying NULL, display:
Pending Approval*/
SELECT 
order_id,
ISNULL(CONVERT(VARCHAR(30),order_approved_at), 'Pending Approval') Approval_status
FROM orders_brazilian;
-----------------------------------------------------------------------------------------------------------------------------------------
/*Calculate the number of delivery days.
If an order has not yet been delivered, instead of showing NULL, display:
0*/
SELECT
     order_id,
    ISNULL(DATEDIFF(DAY,order_purchase_timestamp,order_delivered_customer_date),0)Delivery_Days
FROM orders_brazilian;
-----------------------------------------------------------------------------------------------------------------------------------------------------------
/*Create a report that shows:
Missing_Approval	Missing_Carrier	Missing_Delivery
Each value should represent the number of NULLs in that column.*/
SELECT (COUNT(*) - COUNT(order_approved_at)) AS Missing_Approval ,
(COUNT(*) - COUNT(order_delivered_carrier_date)) AS Missing_carrier,
(COUNT(*) - COUNT(order_delivered_customer_date)) AS Missing_delivery
FROM orders_brazilian
