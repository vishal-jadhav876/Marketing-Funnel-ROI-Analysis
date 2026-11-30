
-- STEP 6: BASIC DATA ANALYSIS

SELECT
    COUNT(*) AS total_campaigns,
    SUM(clicks) AS total_clicks,
    AVG(roi) AS average_roi
FROM marketing_campaigns;