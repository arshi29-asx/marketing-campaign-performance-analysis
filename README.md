# Marketing Campaign Performance Analysis

## Project Overview

This project focuses on analysing digital marketing campaign performance using SQL and Power BI. The objective is to evaluate campaign effectiveness, understand customer engagement, measure marketing KPIs, and identify opportunities to improve advertising performance.

The analysis uses shoe marketing campaign data covering January to March 2026.

## Power BI Dashboard
<img width="2768" height="1472" alt="marketing_campaign_dashboard" src="https://github.com/user-attachments/assets/eb49b765-6ee1-417e-88c3-4cd429f3e68f" />



## Project Objectives

- Analyse overall marketing campaign performance.
- Evaluate campaign-wise revenue, conversions and advertising spend.
- Identify high-performing keywords.
- Compare performance across mobile, desktop and tablet devices.
- Analyse monthly revenue trends.
- Calculate and evaluate key marketing KPIs.

## Tools & Technologies

- **Power BI** – Dashboard development and data visualisation
- **MySQL** – Data cleaning, querying and analysis
- **Excel / CSV** – Dataset handling

## Key Performance Indicators (KPIs)

- Click-Through Rate (CTR)
- Cost Per Click (CPC)
- Conversion Rate
- Cost Per Acquisition (CPA)
- Return on Ad Spend (ROAS)
- Total Impressions
- Total Clicks
- Total Conversions
- Total Revenue
- Total Advertising Spend

## SQL Analysis

SQL was used to clean, transform, validate, and analyse the marketing campaign dataset using MySQL.

The analysis covered:

- Data Cleaning- Identifying duplicate records and creating a cleaned dataset.
- Data Exploration- Examining campaign records, date ranges, and key columns.
- KPI Analysis- Calculating CTR, CPC, Conversion Rate, CPA, and ROAS.
- Campaign Analysis- Comparing campaign performance based on spend, clicks, conversions, revenue, and ROAS.
- Device Analysis- Evaluating performance across mobile, desktop, and tablet.
- Keyword Analysis- Identifying keywords with strong conversion and revenue performance.
- Monthly Trends- Analysing monthly revenue, conversions, and ROAS.
- Advanced SQL- Using CASE statements, subqueries, CTEs, JOINs, and window functions.
- Data Validation- Checking missing values, negative values, duplicate records, and logical inconsistencies.
[View SQL Queries](sql/marketing_campaign_analysis.sql)

## Key Insights

- Search - Brand achieved the highest campaign ROAS at 12.61.
- Display - Retargeting achieved the second-highest campaign ROAS at 7.03.
- Search - Generic recorded the lowest campaign ROAS at 2.75.
- Mobile generated the highest number of conversions.
- Company-related keywords demonstrated strong conversion and revenue performance.
- February experienced a revenue decline, followed by a recovery in March.

## Project Files

- `README.md` – Project documentation
- `sql/` – SQL queries and analysis
- `dashboard/` – Power BI dashboard files
- `images/` – Dashboard screenshots

## Data Quality & Limitations

The original campaign CSV contained 1,260 records. The cleaned SQL table contains 1,249 unique records. An 11-record difference remains under investigation.

Campaign targets used in the SQL JOIN exercises are illustrative practice values, not actual business targets.

The findings are based on the available dataset and should not be interpreted as causal evidence of campaign performance.

## Conclusion

This project helped strengthen my practical skills in SQL, Power BI, data cleaning, KPI analysis and business performance reporting. It demonstrates how marketing data can be transformed into meaningful insights to support data-driven decision-making.

---

**Created by:** Arshi Siddique

**GitHub:** https://github.com/arshi29-asx
