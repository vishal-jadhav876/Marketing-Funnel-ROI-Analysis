CREATE TABLE marketing_campaigns (

    campaign_id BIGINT,
    company VARCHAR(100),
    campaign_type VARCHAR(50),
    target_audience VARCHAR(100),
    duration INTEGER,
    channel_used VARCHAR(50),
    conversion_rate NUMERIC(10,4),
    acquisition_cost NUMERIC(12,2),
    roi NUMERIC(10,4),
    location VARCHAR(100),
    language VARCHAR(50),
    clicks NUMERIC(12,2),
    impressions NUMERIC(12,2),
    engagement_score INTEGER,
    customer_segment VARCHAR(100),
    campaign_date DATE

);


