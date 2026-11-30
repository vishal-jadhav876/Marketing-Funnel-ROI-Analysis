-- STEP 03: DATA IMPORT & VERIFICATION

-- Check Total Records

SELECT COUNT(*) AS total_records
FROM marketing_campaigns;


-- Check First 10 Records

SELECT *
FROM marketing_campaigns
LIMIT 10;


-- Check Table Columns

SELECT column_name, data_type
FROM information_schema.columns
WHERE table_name = 'marketing_campaigns'
ORDER BY ordinal_position;


-- Check Date Range

SELECT
    MIN(campaign_date) AS first_campaign_date,
    MAX(campaign_date) AS last_campaign_date
FROM marketing_campaigns;