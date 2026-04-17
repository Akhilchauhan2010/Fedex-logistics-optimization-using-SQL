
-- TASK 5: DELIVERY AGENT PERFORMANCE


-- 1. Rank Delivery Agents (Per Route) by On-Time Delivery Percentage
-- Objective: See who performs best on specific routes.
SELECT 
    s.Route_ID,
    s.Agent_ID,
    a.Agent_Name,
    COUNT(*) as Total_Deliveries,
    SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) as On_Time_Count,
    (SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 as On_Time_Pct,
    RANK() OVER (PARTITION BY s.Route_ID ORDER BY (SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 DESC) as Route_Rank
FROM fedex_shipments s
JOIN fedex_delivery_agents a ON s.Agent_ID = a.Agent_ID
GROUP BY s.Route_ID, s.Agent_ID, a.Agent_Name;

-- 2. Find Agents with On-Time % Below 85%
-- Objective: Identify agents who need immediate intervention.
SELECT 
    s.Agent_ID,
    a.Agent_Name,
    COUNT(*) as Total_Deliveries,
    (SUM(CASE WHEN s.Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 as On_Time_Pct
FROM fedex_shipments s
JOIN fedex_delivery_agents a ON s.Agent_ID = a.Agent_ID
GROUP BY s.Agent_ID, a.Agent_Name
HAVING On_Time_Pct < 85
ORDER BY On_Time_Pct ASC;

-- 3. Compare Top 5 vs Bottom 5 Agents (Rating & Experience)
-- Objective: Determine if experience or customer rating correlates with speed.
-- Using Subqueries/CTEs to isolate the groups first.

SELECT 
    'Top 5 Agents' AS Performance_Group,
    AVG(Experience_Years) AS Avg_Experience,
    AVG(Avg_Rating) AS Avg_Customer_Rating
FROM fedex_delivery_agents
WHERE Agent_ID IN (
    -- Subquery for Top 5 Agents by On-Time %
    SELECT Agent_ID FROM (
        SELECT Agent_ID, 
               (SUM(CASE WHEN Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 as On_Time_Pct
        FROM fedex_shipments
        GROUP BY Agent_ID
        ORDER BY On_Time_Pct DESC
        LIMIT 5
    ) AS TopAgents
)

UNION ALL

SELECT 
    'Bottom 5 Agents' AS Performance_Group,
    AVG(Experience_Years) AS Avg_Experience,
    AVG(Avg_Rating) AS Avg_Customer_Rating
FROM fedex_delivery_agents
WHERE Agent_ID IN (
    -- Subquery for Bottom 5 Agents by On-Time %
    SELECT Agent_ID FROM (
        SELECT Agent_ID, 
               (SUM(CASE WHEN Delay_Hours <= 0 THEN 1 ELSE 0 END) / COUNT(*)) * 100 as On_Time_Pct
        FROM fedex_shipments
        GROUP BY Agent_ID
        ORDER BY On_Time_Pct ASC
        LIMIT 5
    ) AS BottomAgents
);