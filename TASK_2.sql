-- TASK 2 DELIVERY DELAY ANALYSIS 
use amazon;

select * from orders;
select * from warehouses;

-- a) Calculate delivery delay (in days) for each other

select order_id, actual_delivery_date, order_date,
	datediff(actual_delivery_date, order_date) as delivery_delay_days
    from orders;
    
    -- b) Find top 10 delayed routes based on average delay days.
    
 SELECT 
Route_ID, AVG(DATEDIFF(Actual_Delivery_Date, Order_Date)) AS Avg_Delay FROM Orders
GROUP BY Route_ID
ORDER BY Avg_Delay DESC
LIMIT 10;
    
    -- c) use window functions to rank all orders bu delay within each warehouses.
    
    SELECT Order_ID, Warehouse_ID,
DATEDIFF(Actual_Delivery_Date, Order_Date) AS Delay_Days,
RANK() OVER(PARTITION BY Warehouse_ID
ORDER BY DATEDIFF(Actual_Delivery_Date, Order_Date) DESC
) AS Rank_Delay
FROM Orders;