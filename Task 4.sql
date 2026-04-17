-- =========================================================
-- TASK 4: WAREHOUSE PERFORMANCE
-- =========================================================

-- 1. Top 3 Warehouses with Highest Average Delay
-- Objective: Identify the specific facilities causing the most bottlenecks.
SELECT 
    w.Warehouse_ID,
    w.City,
    AVG(s.Delay_Hours) AS Avg_Delay_Hours
FROM fedex_shipments s
JOIN fedex_warehouses w ON s.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_ID, w.City
ORDER BY Avg_Delay_Hours DESC
LIMIT 3;

-- 2. Total Shipments vs. Delayed Shipments per Warehouse
-- Objective: Compare volume against performance errors.
SELECT 
    w.Warehouse_ID,
    COUNT(s.Shipment_ID) AS Total_Shipments,
    SUM(CASE WHEN s.Delay_Hours > 0 THEN 1 ELSE 0 END) AS Delayed_Shipments,
    (SUM(CASE WHEN s.Delay_Hours > 0 THEN 1 ELSE 0 END) / COUNT(s.Shipment_ID)) * 100 AS Delay_Percentage
FROM fedex_shipments s
JOIN fedex_warehouses w ON s.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_ID;

-- 3. Warehouses exceeding Global Average Delay (Using CTEs)
-- Objective: Find underperforming warehouses compared to the company-wide benchmark.
WITH GlobalAvg AS (
    SELECT AVG(Delay_Hours) as Global_Delay FROM fedex_shipments
),
WarehouseAvg AS (
    SELECT Warehouse_ID, AVG(Delay_Hours) as Wh_Delay
    FROM fedex_shipments
    GROUP BY Warehouse_ID
)
SELECT 
    wa.Warehouse_ID, 
    wa.Wh_Delay, 
    ga.Global_Delay
FROM WarehouseAvg wa, GlobalAvg ga
WHERE wa.Wh_Delay > ga.Global_Delay;

-- 4. Rank All Warehouses by On-Time Delivery Percentage
-- Objective: Create a performance leaderboard.
SELECT 
    w.Warehouse_ID,
    w.City,
    (SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS On_Time_Pct,
    RANK() OVER (ORDER BY (SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 DESC) AS Performance_Rank
FROM fedex_shipments s
JOIN fedex_warehouses w ON s.Warehouse_ID = w.Warehouse_ID
GROUP BY w.Warehouse_ID, w.City;