# FedEx Logistics Optimization using SQL 🚚📊

![SQL](https://img.shields.io/badge/Language-SQL-blue.svg)
![Database](https://img.shields.io/badge/Database-MySQL-orange.svg)
![Status](https://img.shields.io/badge/Status-Completed-green.svg)
![License](https://img.shields.io/badge/License-MIT-yellow.svg)

## 📌 Project Overview
FedEx handles millions of shipments daily, facing increasing delays due to customs, congestion, and weather. This project focuses on identifying bottlenecks and optimizing routes, warehouses, and agent performance using advanced SQL queries.

## 🛠️ Key Tasks & Implementation
The project is divided into 9 analytical tasks:

1. Data Cleaning:** Removing duplicates, handling NULL delay values using route averages, and formatting dates.
2. Delay Analysis:** Calculating actual transit duration and identifying the top 10 delayed routes.
3. Route Optimization:** Analyzing efficiency ratios and identifying critical routes with >20% delayed shipments.
4. Warehouse Performance:** Ranking warehouses by on-time delivery percentages and identifying those exceeding global delay averages.
5. Agent Performance:** Benchmarking top vs. bottom agents based on on-time delivery rates and customer ratings.
6. Tracking Analytics:** Identifying routes with high "In Transit" or "Returned" status frequencies and common delay reasons.
7. KPI Generation:** Establishing global metrics for warehouse utilization, on-time percentage, and source-country performance.

## 📈 Key Insights
* Route Bottlenecks:** A small number of routes cause the majority of delivery delays.
* Operational Inefficiency:** Overloaded warehouses significantly slow down the shipment pipeline.
* Delay Drivers:** Most delays are attributed to weather, customs, or incorrect address information.
* International Scope:** International routes show higher average delays compared to domestic ones.

## 💡 Recommendations
* Targeted Fixes:** Optimize the 3–4 worst delay routes to achieve the highest impact.
* Load Balancing:** Rebalance workloads and staff across overloaded vs. underutilized warehouses.
* Incentives & Training:** Implement a reward system for top-performing agents and training for those underperforming.
* Proactive Tracking:** Use real-time tracking alerts and alternative routing during peak weather/traffic.

## 📂 Database Schema
The analysis utilizes five interconnected tables:
- `delivery_agents`: Experience, Ratings, and Performance metadata.
- `orders`: Order ID and Delivery Type (Express/Standard).
- `routes`: Route ID, Source/Destination, Distance, and Expected Time.
- `shipments`: Shipment ID, Dates, Delay Hours, Status, and Reasons.
- `warehouses`: Warehouse ID, City, and Capacity metrics.

## 🚀 How to Run
1. Import the provided dataset into your SQL environment (e.g., MySQL Workbench).
2. Execute the scripts in order from Task 1 (Cleaning) to Task 7 (KPIs).
3. View the results in the Result Grid for insights and performance rankings.

---
**Author:** Akhil Chauhan
