-- TASK 6 SHIPMENT TRACKING ANALYTICS

Select * from shipment_tracking;

-- a) Last Checkpoint. 
SELECT
order_id,
MAX(checkpoint_time) AS last_checkpoint
FROM shipment_tracking
GROUP BY order_id;

-- b) Most Common Delay Reason. 
SELECT
delay_reason,
COUNT(*) frequency
FROM shipment_tracking
WHERE delay_reason != 'None'
GROUP BY delay_reason
ORDER BY frequency DESC;

-- c) Orders with >2 Delayed Checkpoints. 
SELECT
order_id,
COUNT(*) delay_count
FROM shipment_tracking
WHERE delay_reason != 'None'
GROUP BY order_id
HAVING COUNT(*) > 2;
