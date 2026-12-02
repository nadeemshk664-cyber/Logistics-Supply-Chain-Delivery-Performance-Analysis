# Logistics & Supply Chain Delivey Performance Analysis-
A data analytics project focused on analyzing logistics and supply chain delivery performance using Python, PostgreSQL, and Power BI. Includes data cleaning, SQL analysis, KPI tracking, and an interactive dashboard.

# Project Overview

The Logistics and Supply Chain Delivery Performance Analysis project focuses on analyzing supply chain operations, delivery performance, shipping delays, sales performance, and delivery risks.
The main objective of this project is to transform raw supply chain data into meaningful business insights using data analytics tools.
This project demonstrates an end-to-end data analytics workflow, starting from data cleaning and processing to SQL-based analysis and dashboard visualization.

# Project Objectives

- Analyze overall supply chain and delivery performance.
- Identify shipping delays and delivery risks.
- Evaluate sales performance across product categories.
- Analyze shipping modes and their performance.
- Identify high-risk regions.
- Track monthly delivery risk trends.
- Generate meaningful business insights through visualization.

# Tools & Technologies

Tool| Purpose
Python| Data cleaning, pre-processing and analysis
Pandas| Data manipulation and transformation
NumPy| Numerical operations
PostgreSQL| Data storage and SQL analysis
Power BI| Interactive dashboard and visualization
GitHub| Project documentation and version control

# Project Workflow

1. Data Collection

- Used the DataCo Supply Chain dataset.
- Examined the dataset structure and available fields.

2. Data Cleaning & Preprocessing

- Removed unnecessary and personal information columns.
- Handled date columns and converted them into appropriate formats.
- Created additional analytical columns.
- Standardized column names.
- Excluded cancelled shipping records from the delivered analysis.

3. SQL Analysis

- Imported the cleaned dataset into PostgreSQL.
- Performed business analysis using 30 SQL queries.
- Used aggregations, joins, CTEs and window functions.
- Analyzed delivery performance, sales and shipping risks.

4. Power BI Dashboard

- Connected Power BI with PostgreSQL.
- Created DAX measures and KPI cards.
- Developed visualizations for sales, delivery risks, shipping modes and regional performance.

# Key Performance Indicators (KPIs)

KPI Result
Total Records Analyzed| 172,765
Total Sales| 35.21 Million
Late Delivery Risk| 57.29%
Average Delivery Delay| 0.57 Days
Note: Late Delivery Risk represents the dataset's risk indicator, while Average Delivery Delay represents the calculated delay in days.
"Logistics and Supply Chain Dashboard" (Logistics_Supply_Chain_Dashboard_Pro.png)
The dashboard covers:
- Sales Performance
- Delivery Risk Analysis
- Shipping Mode Analysis
- Regional Risk Analysis
- Monthly Risk Trends
- Product Category Performance
- Delivery Status Overview

Key Business Insights

- Evaluated overall sales performance across the supply chain dataset.
- Analyzed delivery risk across different shipping modes.
- Identified regions with higher delivery risk.
- Examined monthly changes in delivery risk.
- Compared product category sales performance.
- Measured average delivery delay to understand operational efficiency.

# Repository Contents

File| Description
Python Notebook| Data cleaning and analysis
SQL Queries| PostgreSQL business analysis
Cleaned Dataset| Processed supply chain data
Dashboard PNG| Power BI dashboard preview
README.md| Project documentation

- Monitor delivery performance.
- Identify potential delivery risks.
- Understand regional shipping issues.
- Evaluate shipping mode performance.
- Make data-driven operational decisions.

# Conclusion
This project demonstrates how Python, PostgreSQL, and Power BI can be used together to analyze real-world supply chain data.
By combining data pre-processing, SQL analysis, KPI tracking, and dashboard visualization, the project provides useful insights into logistics operations and delivery performance.

