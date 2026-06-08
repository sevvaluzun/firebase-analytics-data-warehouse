
-- ham datayı temizleyip staginge tasımak (Nihai Sürüm)
CREATE OR REPLACE TABLE `staging_data.stg_events` AS
SELECT 
  -- 1. Temel Zaman ve Event Bilgileri

  PARSE_DATE('%Y%m%d', event_date) AS event_date,

  TIMESTAMP_MICROS(event_timestamp) AS event_timestamp,

  event_name,

  TIMESTAMP_MICROS(event_previous_timestamp) AS event_previous_timestamp,
  event_value_in_usd,
  event_bundle_sequence_id,

  -- 2. Kullanıcı Bilgileri
  user_id,
  user_pseudo_id,
  TIMESTAMP_MICROS(user_first_touch_timestamp) AS user_first_touch_timestamp,

CASE
  WHEN user_first_touch_timestamp IS NULL THEN 0
  WHEN event_timestamp < user_first_touch_timestamp THEN 1
  ELSE 0
END AS is_timestamp_anomaly,

CASE
  WHEN user_first_touch_timestamp IS NULL THEN 'unknown_first_touch'
  WHEN event_timestamp < user_first_touch_timestamp THEN 'event_before_first_touch'
  ELSE 'valid'
END AS first_touch_quality_flag,

  user_ltv.revenue AS user_ltv_revenue,
  user_ltv.currency AS user_ltv_currency,

  -- 3. Cihaz (Device) Bilgileri (RECORD Çözülüyor - device_os kaldırıldı)
  device.category AS device_category,
  device.mobile_brand_name AS device_brand,
  device.mobile_model_name AS device_model,
  device.mobile_marketing_name AS device_marketing_name,
  device.operating_system_version AS device_os_version,
  device.language AS device_language,
  device.time_zone_offset_seconds AS device_tz_offset,

  -- 4. Coğrafya (Geo) Bilgileri (RECORD Çözülüyor)
  geo.continent AS geo_continent,
  geo.country AS geo_country,
  geo.region AS geo_region,
  geo.city AS geo_city,

  -- 5. Uygulama (App) ve Trafik Kaynağı Bilgileri
  app_info.id AS app_id,
  app_info.version AS app_version,
  app_info.install_store AS app_install_store,
  traffic_source.name AS campaign_name,
  traffic_source.medium AS campaign_medium,
  traffic_source.source AS campaign_source,
  platform,

  -- 6. Dinamik Parametreler
  (SELECT value.string_value FROM UNNEST(event_params) WHERE key = 'level_name') AS param_level_name,
  (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'score') AS param_score,
  (SELECT value.int_value FROM UNNEST(event_params) WHERE key = 'ad_frequency') AS param_ad_frequency

FROM `ods_data.events_raw`