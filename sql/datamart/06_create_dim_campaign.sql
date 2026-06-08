-- dim_campaign 
CREATE OR REPLACE TABLE `datamart_data.dim_campaign` AS
SELECT DISTINCT
  TO_HEX(SHA256(CONCAT(
    COALESCE(campaign_name, 'unknown'), '|',
    COALESCE(campaign_medium, 'unknown'), '|',
    COALESCE(campaign_source, 'unknown')
  ))) AS campaign_key,

  campaign_name,
  campaign_medium,
  campaign_source

FROM `staging_data.stg_events`;