-- =========================================================
-- TASK 2: DELIVERY DELAY ANALYSIS
-- =========================================================

-- 1. Calculate Delivery Delay (Actual Transit Duration)
-- Objective: Calculate the exact time taken for every shipment (in hours).

SELECT 
    Shipment_ID,
    Pickup_Date,
    Delivery_Date,
    TIMESTAMPDIFF(HOUR, Pickup_Date, Delivery_Date) AS Actual_Transit_Hours,
    Delay_Hours AS Recorded_Delay_Hours
FROM fedex_shipments
LIMIT 20; -- Limiting to 20 just for preview

-- 2. Top 10 Delayed Routes (Based on Average Delay)
-- Objective: Identify which routes consistently experience the longest delays.
SELECT 
    Route_ID,
    AVG(Delay_Hours) AS Avg_Delay_Hours
FROM fedex_shipments
GROUP BY Route_ID
ORDER BY Avg_Delay_Hours DESC
LIMIT 10;

-- 3. Service Level Analysis: Average Delay by Delivery Type
-- Objective: Compare efficiency between "Express" and "Standard" shipping.
SELECT 
    o.Delivery_Type,
    AVG(s.Delay_Hours) AS Avg_Delay_Hours,
    COUNT(s.Shipment_ID) AS Total_Shipments
FROM fedex_shipments s
JOIN fedex_orders o ON s.Order_ID = o.Order_ID
GROUP BY o.Delivery_Type;