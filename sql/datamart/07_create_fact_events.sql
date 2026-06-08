-- fact_events
CREATE OR REPLACE TABLE `datamart_data.fact_events` AS
WITH deduped_events AS (
  SELECT
    *
  FROM `staging_data.stg_events`
  QUALIFY ROW_NUMBER() OVER (
    PARTITION BY
      user_pseudo_id,
      event_timestamp,
      event_name,
      event_bundle_sequence_id
    ORDER BY event_timestamp
  ) = 1
)

SELECT
  TO_HEX(SHA256(CONCAT(
    COALESCE(e.user_pseudo_id, 'unknown'), '|',
    CAST(e.event_timestamp AS STRING), '|',
    COALESCE(e.event_name, 'unknown'), '|',
    CAST(COALESCE(e.event_bundle_sequence_id, 0) AS STRING)
  ))) AS event_key,

  d.date_key,
  u.user_key,
  dev.device_key,
  c.campaign_key,

  e.event_date,
  DATE(e.event_timestamp) AS event_timestamp_date,
  e.event_timestamp,

  e.event_name,
  e.event_previous_timestamp,
  e.event_value_in_usd,
  e.event_bundle_sequence_id,
  e.platform,

  e.param_level_name,
  e.param_score,
  e.param_ad_frequency,

  e.is_timestamp_anomaly,
  e.first_touch_quality_flag

FROM deduped_events e

LEFT JOIN `datamart_data.dim_date` d
  ON e.event_date = d.full_date

LEFT JOIN `datamart_data.dim_user` u
  ON e.user_pseudo_id = u.user_pseudo_id

LEFT JOIN `datamart_data.dim_device` dev
  ON TO_HEX(SHA256(CONCAT(
    COALESCE(e.device_category, 'unknown'), '|',
    COALESCE(e.device_brand, 'unknown'), '|',
    COALESCE(e.device_model, 'unknown'), '|',
    COALESCE(e.device_marketing_name, 'unknown'), '|',
    COALESCE(e.device_os_version, 'unknown'), '|',
    COALESCE(e.device_language, 'unknown'), '|',
    CAST(COALESCE(e.device_tz_offset, 0) AS STRING)
  ))) = dev.device_key

LEFT JOIN `datamart_data.dim_campaign` c
  ON TO_HEX(SHA256(CONCAT(
    COALESCE(e.campaign_name, 'unknown'), '|',
    COALESCE(e.campaign_medium, 'unknown'), '|',
    COALESCE(e.campaign_source, 'unknown')
  ))) = c.campaign_key;