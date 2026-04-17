-- =========================================================
-- TASK 3: ROUTE OPTIMIZATION INSIGHTS
-- =========================================================

-- 1. Performance Metrics per Route (Actual vs. Expected)
-- Objective: Calculate actual average transit time and delays for every route.
SELECT 
    r.Route_ID,
    r.Source_City,
    r.Destination_City,
    r.Avg_Transit_Time_Hours AS Expected_Time,
    AVG(TIMESTAMPDIFF(HOUR, s.Pickup_Date, s.Delivery_Date)) AS Actual_Avg_Transit_Time,
    AVG(s.Delay_Hours) AS Avg_Delay_Hours
FROM fedex_routes r
LEFT JOIN fedex_shipments s ON r.Route_ID = s.Route_ID
GROUP BY r.Route_ID, r.Source_City, r.Destination_City, r.Avg_Transit_Time_Hours;

-- 2. Efficiency Ratio Analysis
-- Objective: Identify routes that are slow relative to their distance.

SELECT 
    Route_ID,
    Source_City,
    Destination_City,
    Distance_KM,
    Avg_Transit_Time_Hours,
    (Distance_KM / Avg_Transit_Time_Hours) AS Efficiency_Ratio
FROM fedex_routes
ORDER BY Efficiency_Ratio ASC
LIMIT 3;

-- 3. Critical Routes Identification (>20% Delayed Shipments)
-- Objective: Find routes where a significant portion of shipments miss the expected deadline.
WITH RoutePerformance AS (
    SELECT 
        s.Route_ID,
        COUNT(*) AS Total_Shipments,
        SUM(CASE 
            WHEN TIMESTAMPDIFF(HOUR, s.Pickup_Date, s.Delivery_Date) > r.Avg_Transit_Time_Hours 
            THEN 1 
            ELSE 0 
        END) AS Delayed_Beyond_Expected_Count
    FROM fedex_shipments s
    JOIN fedex_routes r ON s.Route_ID = r.Route_ID
    GROUP BY s.Route_ID
)
SELECT 
    Route_ID,
    Total_Shipments,
    Delayed_Beyond_Expected_Count,
    (Delayed_Beyond_Expected_Count / Total_Shipments) * 100 AS Percent_Delayed_Beyond_Expected
FROM RoutePerformance
WHERE (Delayed_Beyond_Expected_Count / Total_Shipments) > 0.20
ORDER BY Percent_Delayed_Beyond_Expected DESC;