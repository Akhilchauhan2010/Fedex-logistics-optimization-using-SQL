
-- TASK 6: SHIPMENT TRACKING ANALYTICS


-- 1. Display latest status and delivery date for all shipments
-- Objective: Track the current state of every shipment[cite: 78].
SELECT 
    Shipment_ID, 
    Delivery_Status, 
    Delivery_Date 
FROM fedex_shipments 
LIMIT 0, 1000;

-- 2. Identify routes where the majority (>50%) of shipments are "In Transit" or "Returned"
-- Objective: Find routes that are struggling to complete deliveries.
SELECT 
    Route_ID,
    COUNT(*) AS Total_Shipments,
    SUM(CASE WHEN Delivery_Status IN ('In Transit', 'Returned') THEN 1 ELSE 0 END) AS Unsuccessful_Count,
    (SUM(CASE WHEN Delivery_Status IN ('In Transit', 'Returned') THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS Unsuccessful_Percentage
FROM fedex_shipments
GROUP BY Route_ID
HAVING Unsuccessful_Percentage > 50
LIMIT 0, 1000;
-- 3. Find the most frequent delay reasons
-- Objective: Identify the common causes of delays using the 'Delay_Reason' column.
SELECT 
    Delay_Reason, 
    COUNT(*) AS Frequency 
FROM fedex_shipments 
WHERE Delay_Reason IS NOT NULL 
  AND Delay_Reason != 'None' 
GROUP BY Delay_Reason 
ORDER BY Frequency DESC 
LIMIT 0, 1000;


-- 4. Identify orders with exceptionally high delay (>120 hours)
-- Objective: Flag severe bottlenecks for investigation.
SELECT 
    s.Shipment_ID,
    s.Order_ID,
    s.Route_ID,
    s.Delay_Hours,
    s.Delay_Reason
FROM fedex_shipments s
WHERE s.Delay_Hours > 120
ORDER BY s.Delay_Hours DESC
LIMIT 0, 1000;