create database amazon;
use amazon;
show tables;
select * from orders;
select * from routes;
select * from warehouses;
select * from delivery_agents;
select * from shipment_tracking;

-- task 1 data cleaning and preparation 

-- a) identify and delete duplicate order_id records 
-- there are order_id in 2 tables i,e. orders table and shipment-tracking table
-- identify duplicates query:


SELECT * FROM orders;
SELECT Order_ID, COUNT(*) as duplicate_count FROM orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

SELECT Order_ID, COUNT(*) as duplicate_count FROM shipment_tracking
GROUP BY Order_ID
HAVING COUNT(*) > 1;


SELECT *,
ROW_NUMBER() OVER (PARTITION BY Order_ID ORDER BY Order_ID) AS row_num
FROM orders;

DELETE FROM orders
WHERE Order_ID IN
(
SELECT Order_ID
FROM
(
SELECT Order_ID,
ROW_NUMBER() OVER (PARTITION BY Order_ID ORDER BY Order_ID) AS rn
FROM orders
) temp
WHERE rn > 1
);

SELECT Order_ID, COUNT(*)
FROM orders
GROUP BY Order_ID
HAVING COUNT(*) > 1;

-- b) replace null traffic_delay_min with the average delay for that route.

select * from routes;
SELECT *
FROM routes
WHERE Traffic_Delay_Min IS NULL;


SELECT Route_ID,
AVG(Traffic_Delay_Min) AS Avg_Delay
FROM routes
GROUP BY Route_ID;


-- c) convert all date columns into YYYY-MM-DD format using SQL functions:


SELECT 
   date_format(order_date, '%Y-%m-%d') as ordered_date,
   date_format(expected_delivery_date, '%Y-%m-%d') as Exp_Del_Date,
   date_format( Actual_Delivery_Date, '%Y-%m-%d') as Actual_Del_Date
from orders;

-- d) Ensure that no actual_delivery_date is before oerder_date( flag such records).

SELECT * FROM orders
WHERE Actual_Delivery_Date < Order_Date;

UPDATE orders
SET Date_Error = 'Invalid'
WHERE Actual_Delivery_Date < Order_Date;

SELECT * FROM orders
WHERE Date_Error = 'Invalid';
