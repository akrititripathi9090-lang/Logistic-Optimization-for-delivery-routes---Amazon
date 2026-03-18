-- TASK 4 WAREHOUSE PERFORMANCE

select * from warehouses;

-- a) Top 3 Warehouses with Highest Average Processing Time. 

SELECT Warehouse_id, AVG(Processing_Time_Min) AS Avg_Processing_Time_min
FROM warehouses
GROUP BY Warehouse_ID
ORDER BY Avg_Processing_Time_min DESC
LIMIT 3;

-- b) Calculate Total vs Delayed Shipments. 
 
SELECT 
    Warehouse_ID,
    COUNT(Order_ID) AS Total_Shipments,
    SUM(CASE 
        WHEN Actual_Delivery_Date > Expected_Delivery_Date 
        THEN 1 
        ELSE 0 
    END) AS Delayed_Shipments
FROM Orders
GROUP BY Warehouse_ID;

-- c) Find Bottleneck Warehouses Using CTE. 

WITH AvgProcessing AS (
    SELECT AVG(Processing_Time_Min) AS Global_Avg
    FROM warehouses
)

SELECT 
    Warehouse_ID,
    Processing_Time_Min
FROM warehouses
WHERE Processing_Time_Min >
      (SELECT Global_Avg FROM AvgProcessing);
      
      -- d) Rank Warehouses by On-Time Delivery %.
      
      SELECT 
Warehouse_ID,
COUNT(*) AS Total_Shipments,
SUM(CASE 
WHEN DATEDIFF(Actual_Delivery_Date, Order_Date) <= 0 
THEN 1 ELSE 0 END) AS OnTime_Deliveries,

(SUM(CASE 
WHEN DATEDIFF(Actual_Delivery_Date, Order_Date) <= 0 
THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS OnTime_Percentage,

RANK() OVER(
ORDER BY 
(SUM(CASE 
WHEN DATEDIFF(Actual_Delivery_Date, Order_Date) <= 0 
THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) DESC
) AS Warehouse_Rank

FROM Orders
GROUP BY Warehouse_ID;

