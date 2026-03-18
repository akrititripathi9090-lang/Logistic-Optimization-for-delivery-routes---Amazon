-- TASK 7 ADVANCED KPI REPORTING 

-- a) Average Delivery Delay per Region.  

SELECT
start_location,
AVG(DATEDIFF(actual_delivery_date, order_date)) avg_delay
FROM orders o
JOIN routes r
ON o.route_id = r.route_id
GROUP BY start_location;

-- b) On-Time Delivery %
SELECT
(SUM(CASE WHEN actual_delivery_date <= expected_delivery_date THEN 1 ELSE 0 END)/COUNT(*))*100 AS on_time_percent
FROM orders;

-- c) Average Traffic Delay per Route. 
SELECT
route_id,
AVG(traffic_delay_min) avg_traffic_delay
FROM routes
GROUP BY route_id;
