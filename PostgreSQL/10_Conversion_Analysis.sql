-- STEP 10: CONVERSION ANALYSIS

SELECT
    channel_used,
    AVG(conversion_rate) AS avg_conversion
FROM marketing_campaigns_clean
GROUP BY channel_used
ORDER BY avg_conversion DESC;