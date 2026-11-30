-- STEP 5: DATA CLEANING USING SQL

SELECT
    NULLIF(TRIM(company), '') AS company,
    NULLIF(TRIM(channel_used), '') AS channel
FROM marketing_campaigns;