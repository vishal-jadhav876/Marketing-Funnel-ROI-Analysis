-- STEP 04: DATA VALIDATION


SELECT COUNT(*) AS total_records
FROM marketing_campaigns;

SELECT campaign_id, COUNT(*)
FROM marketing_campaigns
GROUP BY campaign_id
HAVING COUNT(*) > 1;