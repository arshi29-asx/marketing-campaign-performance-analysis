
-- =====================================================
-- PROJECT: Marketing Campaign Performance Analysis
-- TOOL: MySQL Workbench
-- DATABASE: marketing_analysis
-- TABLE: marketing_campaigns_clean
-- =====================================================

USE marketing_analysis;


-- 1. DATA EXPLORATION
-- Check total records

SELECT COUNT(*) AS Total_Records
FROM marketing_campaigns_clean;


-- 2. VIEW SAMPLE DATA

SELECT *
FROM marketing_campaigns_clean
LIMIT 10;


-- 3. OVERALL CAMPAIGN PERFORMANCE

SELECT
    COUNT(*) AS Total_Records,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    ROUND(SUM(Cost), 2) AS Total_Ad_Spend,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM marketing_campaigns_clean;


-- 4. OVERALL MARKETING KPIs

SELECT
    ROUND(SUM(Clicks) / SUM(Impressions) * 100, 2) AS CTR,
    ROUND(SUM(Cost) / SUM(Clicks), 2) AS CPC,
    ROUND(SUM(Conversions) / SUM(Clicks) * 100, 2) AS Conversion_Rate,
    ROUND(SUM(Cost) / SUM(Conversions), 2) AS CPA,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS
FROM marketing_campaigns_clean;


-- 5. CAMPAIGN-WISE PERFORMANCE

SELECT
    Campaign,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    ROUND(SUM(Cost), 2) AS Total_Spend,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM marketing_campaigns_clean
GROUP BY Campaign
ORDER BY Total_Revenue DESC;


-- 6. CAMPAIGN-WISE KPIs

SELECT
    Campaign,
    ROUND(SUM(Clicks) / SUM(Impressions) * 100, 2) AS CTR,
    ROUND(SUM(Cost) / SUM(Clicks), 2) AS CPC,
    ROUND(SUM(Conversions) / SUM(Clicks) * 100, 2) AS Conversion_Rate,
    ROUND(SUM(Cost) / SUM(Conversions), 2) AS CPA,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS
FROM marketing_campaigns_clean
GROUP BY Campaign
ORDER BY ROAS DESC;


-- 7. DEVICE-WISE PERFORMANCE

SELECT
    Device,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Cost), 2) AS Total_Spend,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS
FROM marketing_campaigns_clean
GROUP BY Device
ORDER BY ROAS DESC;


-- 8. KEYWORD PERFORMANCE

SELECT
    Keyword,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Cost), 2) AS Total_Spend,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM marketing_campaigns_clean
GROUP BY Keyword
ORDER BY Total_Conversions DESC;


-- 9. KEYWORD-WISE ROAS

SELECT
    Keyword,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Cost), 2) AS Total_Spend,
    ROUND(SUM(Revenue), 2) AS Total_Revenue,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS
FROM marketing_campaigns_clean
GROUP BY Keyword
ORDER BY ROAS DESC;


-- 10. MONTHLY PERFORMANCE

SELECT
    MONTH(Date) AS Month_Number,
    MONTHNAME(Date) AS Month_Name,
    SUM(Impressions) AS Total_Impressions,
    SUM(Clicks) AS Total_Clicks,
    SUM(Conversions) AS Total_Conversions,
    ROUND(SUM(Cost), 2) AS Total_Spend,
    ROUND(SUM(Revenue), 2) AS Total_Revenue
FROM marketing_campaigns_clean
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY Month_Number;


-- 11. MONTHLY ROAS AND CPA

SELECT
    MONTHNAME(Date) AS Month_Name,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS,
    ROUND(SUM(Cost) / SUM(Conversions), 2) AS CPA
FROM marketing_campaigns_clean
GROUP BY MONTH(Date), MONTHNAME(Date)
ORDER BY MONTH(Date);


-- 12. CASE STATEMENT: CAMPAIGN CATEGORISATION

SELECT
    Campaign,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS,
    CASE
        WHEN SUM(Revenue) / SUM(Cost) >= 8
            THEN 'High Performance'
        WHEN SUM(Revenue) / SUM(Cost) >= 5
            THEN 'Medium Performance'
        ELSE 'Low Performance'
    END AS Performance_Category
FROM marketing_campaigns_clean
GROUP BY Campaign
ORDER BY ROAS DESC;


-- 13. SUBQUERY: CAMPAIGNS ABOVE OVERALL ROAS

SELECT
    Campaign,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS
FROM marketing_campaigns_clean
GROUP BY Campaign
HAVING SUM(Revenue) / SUM(Cost) >
(
    SELECT SUM(Revenue) / SUM(Cost)
    FROM marketing_campaigns_clean
)
ORDER BY ROAS DESC;


-- 14. CTE AND RANK()

WITH campaign_performance AS (
    SELECT
        Campaign,
        SUM(Revenue) AS Total_Revenue,
        SUM(Cost) AS Total_Cost
    FROM marketing_campaigns_clean
    GROUP BY Campaign
)
SELECT
    Campaign,
    ROUND(Total_Revenue / Total_Cost, 2) AS ROAS,
    RANK() OVER (
        ORDER BY Total_Revenue / Total_Cost DESC
    ) AS Campaign_Rank
FROM campaign_performance;


-- 15. DENSE_RANK()

SELECT
    Campaign,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS,
    DENSE_RANK() OVER (
        ORDER BY SUM(Revenue) / SUM(Cost) DESC
    ) AS Campaign_Position
FROM marketing_campaigns_clean
GROUP BY Campaign;


-- 16. ROW_NUMBER()

SELECT
    Campaign,
    ROUND(SUM(Revenue) / SUM(Cost), 2) AS ROAS,
    ROW_NUMBER() OVER (
        ORDER BY SUM(Revenue) / SUM(Cost) DESC
    ) AS Campaign_Row
FROM marketing_campaigns_clean
GROUP BY Campaign;


-- 17. LAG(): PREVIOUS MONTH REVENUE

WITH monthly_revenue AS (
    SELECT
        MONTH(Date) AS Month_Number,
        MONTHNAME(Date) AS Month_Name,
        SUM(Revenue) AS Total_Revenue
    FROM marketing_campaigns_clean
    GROUP BY MONTH(Date), MONTHNAME(Date)
)
SELECT
    Month_Name,
    ROUND(Total_Revenue, 2) AS Revenue,
    ROUND(
        LAG(Total_Revenue) OVER (ORDER BY Month_Number),
        2
    ) AS Previous_Month_Revenue
FROM monthly_revenue
ORDER BY Month_Number;


-- 18. MONTH-OVER-MONTH REVENUE GROWTH

WITH monthly_revenue AS (
    SELECT
        MONTH(Date) AS Month_Number,
        MONTHNAME(Date) AS Month_Name,
        SUM(Revenue) AS Total_Revenue
    FROM marketing_campaigns_clean
    GROUP BY MONTH(Date), MONTHNAME(Date)
)
SELECT
    Month_Name,
    ROUND(Total_Revenue, 2) AS Revenue,
    ROUND(
        (
            Total_Revenue -
            LAG(Total_Revenue) OVER (ORDER BY Month_Number)
        ) /
        LAG(Total_Revenue) OVER (ORDER BY Month_Number) * 100,
        2
    ) AS MoM_Growth_Percentage
FROM monthly_revenue
ORDER BY Month_Number;


-- 19. CREATE CAMPAIGN TARGETS TABLE
-- Illustrative practice targets, not actual business targets.

CREATE TABLE campaign_targets (
    Campaign VARCHAR(100),
    Target_ROAS DECIMAL(5,2)
);

INSERT INTO campaign_targets (Campaign, Target_ROAS)
VALUES
('Search - Brand', 8.00),
('Performance Max', 6.00),
('Search - Non Brand', 5.00),
('Search - Generic', 4.00),
('Display - Retargeting', 6.00);


-- 20. INNER JOIN: ACTUAL VS TARGET ROAS

SELECT
    a.Campaign,
    ROUND(SUM(a.Revenue) / SUM(a.Cost), 2) AS Actual_ROAS,
    t.Target_ROAS
FROM marketing_campaigns_clean AS a
INNER JOIN campaign_targets AS t
    ON a.Campaign = t.Campaign
GROUP BY a.Campaign, t.Target_ROAS
ORDER BY Actual_ROAS DESC;


-- 21. LEFT JOIN

SELECT
    a.Campaign,
    t.Target_ROAS
FROM marketing_campaigns_clean AS a
LEFT JOIN campaign_targets AS t
    ON a.Campaign = t.Campaign
GROUP BY a.Campaign, t.Target_ROAS;


-- 22. FIND CAMPAIGNS WITHOUT TARGETS

SELECT DISTINCT
    a.Campaign
FROM marketing_campaigns_clean AS a
LEFT JOIN campaign_targets AS t
    ON a.Campaign = t.Campaign
WHERE t.Campaign IS NULL;


-- 23. NULL VALUE VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Date IS NULL THEN 1 ELSE 0 END) AS Missing_Dates,
    SUM(CASE WHEN Campaign IS NULL THEN 1 ELSE 0 END) AS Missing_Campaigns,
    SUM(CASE WHEN Keyword IS NULL THEN 1 ELSE 0 END) AS Missing_Keywords,
    SUM(CASE WHEN Device IS NULL THEN 1 ELSE 0 END) AS Missing_Devices,
    SUM(CASE WHEN Impressions IS NULL THEN 1 ELSE 0 END) AS Missing_Impressions,
    SUM(CASE WHEN Clicks IS NULL THEN 1 ELSE 0 END) AS Missing_Clicks,
    SUM(CASE WHEN Cost IS NULL THEN 1 ELSE 0 END) AS Missing_Cost,
    SUM(CASE WHEN Conversions IS NULL THEN 1 ELSE 0 END) AS Missing_Conversions,
    SUM(CASE WHEN Revenue IS NULL THEN 1 ELSE 0 END) AS Missing_Revenue
FROM marketing_campaigns_clean;


-- 24. NEGATIVE VALUE VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Impressions < 0 THEN 1 ELSE 0 END) AS Negative_Impressions,
    SUM(CASE WHEN Clicks < 0 THEN 1 ELSE 0 END) AS Negative_Clicks,
    SUM(CASE WHEN Cost < 0 THEN 1 ELSE 0 END) AS Negative_Cost,
    SUM(CASE WHEN Conversions < 0 THEN 1 ELSE 0 END) AS Negative_Conversions,
    SUM(CASE WHEN Revenue < 0 THEN 1 ELSE 0 END) AS Negative_Revenue
FROM marketing_campaigns_clean;


-- 25. LOGICAL CONSISTENCY VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    SUM(CASE WHEN Clicks > Impressions THEN 1 ELSE 0 END)
        AS Clicks_Above_Impressions,
    SUM(CASE WHEN Clicks > 0 AND Impressions = 0 THEN 1 ELSE 0 END)
        AS Clicks_With_Zero_Impressions,
    SUM(CASE WHEN Conversions > Clicks THEN 1 ELSE 0 END)
        AS Conversions_Above_Clicks
FROM marketing_campaigns_clean;


-- 26. DUPLICATE VALIDATION

SELECT
    COUNT(*) AS Total_Rows,
    COUNT(DISTINCT
        Date, Campaign, Keyword, Device,
        Impressions, Clicks, Cost, Conversions, Revenue,
        CTR, CPC, `Conversion Rate`, CPA, ROAS
    ) AS Unique_Rows
FROM marketing_campaigns_clean;


-- 27. CHECK TABLE STRUCTURE

DESCRIBE marketing_campaigns_clean;


-- 28. CHECK STORED CTR AND CONVERSION RATE

SELECT
    CTR,
    CTR_numeric,
    `Conversion Rate`,
    Conversion_Rate_numeric
FROM marketing_campaigns_clean
LIMIT 10;
