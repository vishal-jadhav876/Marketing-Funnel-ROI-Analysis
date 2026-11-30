-- STEP 7: CAMPAIGN ANALYSIS

SELECT
    campaign_type,
    AVG(roi) AS avg_roi,
    AVG(conversion_rate) AS avg_conversion
FROM marketing_campaigns
GROUP BY campaign_type
ORDER BY avg_roi DESC;