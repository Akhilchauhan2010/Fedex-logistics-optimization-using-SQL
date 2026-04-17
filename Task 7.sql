
-- TASK 7: ADVANCED KPI REPORTING

-- 1. Average Delivery Delay per Source_Country
-- Insight: Identifies which countries have the slowest outbound logistics.
SELECT 
    r.Source_Country,
    AVG(s.Delay_Hours) AS Avg_Delay_Hours
FROM fedex_shipments s
JOIN fedex_routes r ON s.Route_ID = r.Route_ID
GROUP BY r.Source_Country
ORDER BY Avg_Delay_Hours DESC;

-- 2. On-Time Delivery Percentage (Global Metric)
-- Insight: The overall success rate of the network (Target is usually >95%).
SELECT 
    (SUM(CASE WHEN Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 AS On_Time_Delivery_Percentage
FROM fedex_shipments;

-- 3. Average Delay (in hours) per Route_ID
-- Insight: Granular view of performance to spot specific problem routes.
SELECT 
    Route_ID,
    AVG(Delay_Hours) AS Avg_Delay_Hours
FROM fedex_shipments
GROUP BY Route_ID
ORDER BY Avg_Delay_Hours DESC;

-- 4. Warehouse Utilization %
-- Note: This calculates utilization based on total shipments in the dataset vs daily capacity.
SELECT 
    w.Warehouse_ID,
    w.Capacity_per_day,
    COUNT(s.Shipment_ID) AS Shipments_Handled,
    (COUNT(s.Shipment_ID) / w.Capacity_per_day) * 100 AS Utilization_Percentage
FROM fedex_warehouses w
LEFT JOIN fedex_shipments s ON w.Warehouse_ID = s.Warehouse_ID
GROUP BY w.Warehouse_ID, w.Capacity_per_day
ORDER BY Utilization_Percentage DESC;