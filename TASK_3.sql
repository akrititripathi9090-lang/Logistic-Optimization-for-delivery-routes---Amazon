-- TASK 3 ROUTE OPTIMIZATION INSIGHTS

use amazon;
select * from orders;
select * from routes;

-- a) FOR EACH ROUTE CALCULATE:

-- AVERAGE DELIVERY TIME (IN DAYS). 

SELECT Route_ID,
AVG(DATEDIFF(Actual_Delivery_Date, Order_Date)) AS Avg_Delivery_Time_Days
FROM Orders
GROUP BY Route_ID;

-- AVERAGE TRAFFIC, DELAY. 

SELECT Route_ID,
AVG(Traffic_Delay_Min) AS Avg_Traffic_Delay
FROM Routes
GROUP BY Route_ID;

-- DISTANCE-TO-TIME EFFICIENCY RATIO: DISTANCE_KM/ AVERAGE_TRAVEL_TIME_MIN. 

SELECT Route_ID, Distance_KM, Average_Travel_Time_Min,
(Distance_KM / Average_Travel_Time_Min) AS Efficiency_Ratio
FROM Routes;

-- b) IDENTIFY 3 ROUTES WITH THE WORST EFFICIENCY RATIO. 

SELECT Route_ID, Distance_KM, Average_Travel_Time_Min,
(Distance_KM / Average_Travel_Time_Min) AS Efficiency_Ratio
FROM Routes
ORDER BY Efficiency_Ratio ASC
LIMIT 3;

-- c) Find Routes with > 20% Delayed Shipments. 

SELECT Route_ID, COUNT(*) AS Total_Shipments,
SUM(CASE 
WHEN DATEDIFF(Actual_Delivery_Date, Order_Date) > 0 
THEN 1 ELSE 0 END) AS Delayed_Shipments,
(SUM(CASE 
WHEN DATEDIFF(Actual_Delivery_Date, Order_Date) > 0 
THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) AS Delay_Percentage
FROM Orders
GROUP BY Route_ID
HAVING Delay_Percentage > 20;

-- d) RECOMMEND POTENTIAL ROUTES FRO OPTIMIZATION. 

select route_id, average_travel_time_min,
avg(traffic_delay_min) as avg_traffic_delay,
avg(distance_km/average_travel_time_min) as efficiency_ratio
from routes
group by route_id, average_travel_time_min
having efficiency_ratio < 0.5
or avg_traffic_delay > 15;

