-- TASK 5 DELIVERY AGENT PERFORMANCE

SELECT * FROM Delivery_Agents;


-- a) Rank Agents (Per Route) by On-Time Delivery %. 

select agent_id,
route_id,
on_time_percentage,
rank() over (
partition by route_id
order by on_time_percentage desc
) as agent_rank
from delivery_agents;

-- b) Agents with On-Time <80%

SELECT agent_id,
route_id,
on_time_percentage
from delivery_agents
where on_time_percentage < 80;

-- c) Compare Top 5 vs Bottom 5 Agents Speed. 

SELECT 
'top 5 agent' As agent_gruop,
avg(avg_speed_km_hr) as avg_speed
FROM delivery_agents
GROUP BY agent_id
ORDER BY avg_speed DESC
LIMIT 5;
 