-- dim_user
CREATE OR REPLACE TABLE `datamart_data.dim_user` AS
WITH user_base AS (
  SELECT
    user_pseudo_id,

    MIN(event_timestamp) AS first_event_timestamp,

    MIN(user_first_touch_timestamp) AS original_first_touch_timestamp,

    COALESCE(
      LEAST(
        MIN(user_first_touch_timestamp),
        MIN(event_timestamp)
      ),
      MIN(event_timestamp),
      MIN(user_first_touch_timestamp)
    ) AS corrected_first_touch_timestamp,

    COUNT(*) AS total_events,

    COUNTIF(is_timestamp_anomaly = 1) AS timestamp_anomaly_events,

    ARRAY_AGG(
      platform
      IGNORE NULLS
      ORDER BY event_timestamp
      LIMIT 1
    )[SAFE_OFFSET(0)] AS first_platform,

    ARRAY_AGG(
      device_language
      IGNORE NULLS
      ORDER BY event_timestamp
      LIMIT 1
    )[SAFE_OFFSET(0)] AS first_device_language,

    ARRAY_AGG(
      geo_country
      IGNORE NULLS
      ORDER BY event_timestamp
      LIMIT 1
    )[SAFE_OFFSET(0)] AS first_geo_country

  FROM `staging_data.stg_events`
  GROUP BY user_pseudo_id
)

SELECT
  TO_HEX(SHA256(user_pseudo_id)) AS user_key,

  user_pseudo_id,

  original_first_touch_timestamp,

  first_event_timestamp,

  corrected_first_touch_timestamp,

  total_events,

  timestamp_anomaly_events,

  CASE
    WHEN timestamp_anomaly_events > 0 THEN 1
    ELSE 0
  END AS has_timestamp_anomaly,

  first_platform,

  first_device_language,

  first_geo_country

FROM user_base;