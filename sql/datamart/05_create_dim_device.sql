-- dim_device
CREATE OR REPLACE TABLE `datamart_data.dim_device` AS
SELECT DISTINCT
  TO_HEX(SHA256(CONCAT(
    COALESCE(device_category, 'unknown'), '|',
    COALESCE(device_brand, 'unknown'), '|',
    COALESCE(device_model, 'unknown'), '|',
    COALESCE(device_marketing_name, 'unknown'), '|',
    COALESCE(device_os_version, 'unknown'), '|',
    COALESCE(device_language, 'unknown'), '|',
    CAST(COALESCE(device_tz_offset, 0) AS STRING)
  ))) AS device_key,

  device_category,
  device_brand,
  device_model,
  device_marketing_name,
  device_os_version,
  device_language,
  device_tz_offset

FROM `staging_data.stg_events`;