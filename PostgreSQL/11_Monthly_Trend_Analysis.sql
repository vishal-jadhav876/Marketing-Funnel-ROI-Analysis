-- STEP 11: MONTHLY TREND ANALYSIS

SELECT
    DATE_TRUNC('month', campaign_date) AS month,
    COUNT(*) AS total_campaigns,
    AVG(roi) AS monthly_roi
FROM marketing_campaigns_clean
GROUP BY month
ORDER BY month;