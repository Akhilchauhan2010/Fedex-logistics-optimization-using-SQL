-- =========================================================
-- TASK 1: DATA CLEANING & PREPARATION
-- =========================================================

-- 1. Identify and Delete Duplicates
-- Objective: Find records where the Primary Key (Order_ID or Shipment_ID) appears more than once.

-- A) Identify Duplicate Shipments
SELECT Shipment_ID, COUNT(*) 
FROM fedex_shipments 
GROUP BY Shipment_ID 
HAVING COUNT(*) > 1;

-- B) Identify Duplicate Orders
SELECT Order_ID, COUNT(*) 
FROM fedex_orders 
GROUP BY Order_ID 
HAVING COUNT(*) > 1;


-- 2. Handle Missing Values (Null Delay_Hours)
-- Objective: Fill null 'Delay_Hours' with the average delay of that specific route.

-- First, disable safe update mode to allow mass updates
SET SQL_SAFE_UPDATES = 0;

UPDATE fedex_shipments s
JOIN (
    SELECT Route_ID, AVG(Delay_Hours) as Avg_Delay
    FROM fedex_shipments
    WHERE Delay_Hours IS NOT NULL
    GROUP BY Route_ID
) r ON s.Route_ID = r.Route_ID
SET s.Delay_Hours = r.Avg_Delay
WHERE s.Delay_Hours IS NULL;


-- 3. Date Formatting
-- Objective: Ensure dates are in YYYY-MM-DD HH:MM:SS format.

SELECT 
    DATE_FORMAT(Order_Date, '%Y-%m-%d %H:%i:%s') as Formatted_Order_Date 
FROM fedex_orders 
LIMIT 5;

SELECT 
    DATE_FORMAT(Pickup_Date, '%Y-%m-%d %H:%i:%s') as Formatted_Pickup_Date,
    DATE_FORMAT(Delivery_Date, '%Y-%m-%d %H:%i:%s') as Formatted_Delivery_Date
FROM fedex_shipments
LIMIT 5;


-- 4. Integrity Check: Invalid Dates
-- Objective: Flag records where Delivery happens BEFORE Pickup .

SELECT * FROM fedex_shipments 
WHERE Delivery_Date < Pickup_Date;


-- 5. Validate Referential Integrity
-- Objective: Ensure all foreign keys (Route_ID, Agent_ID) in Shipments actually exist in their parent tables.

-- Check for invalid Route_IDs in Shipments
SELECT DISTINCT s.Route_ID 
FROM fedex_shipments s
LEFT JOIN fedex_routes r ON s.Route_ID = r.Route_ID
WHERE r.Route_ID IS NULL;

-- Check for invalid Agent_IDs in Shipments
SELECT DISTINCT s.Agent_ID 
FROM fedex_shipments s
LEFT JOIN fedex_delivery_agents a ON s.Agent_ID = a.Agent_ID
WHERE a.Agent_ID IS NULL;

-- Re-enable safe update mode
SET SQL_SAFE_UPDATES = 1;