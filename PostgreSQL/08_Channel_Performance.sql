-- STEP 8: CHANNEL PERFORMANCE ANALYSIS

SELECT
    channel_used,
    SUM(clicks) AS total_clicks,
    AVG(roi) AS avg_roi
FROM marketing_campaigns
GROUP BY channel_used
ORDER BY avg_roi DESC;