-- Quality Check: Dimension Key Validation
--
-- Purpose:
-- Verify that primary keys in dimension tables are unique.
--
-- Expected Result:
-- No rows returned.

SELECT 'dim_user' AS table_name, user_key AS key_value, COUNT(*) AS cnt
FROM `datamart_data.dim_user`
GROUP BY user_key
HAVING COUNT(*) > 1

UNION ALL

SELECT 'dim_device', device_key, COUNT(*)
FROM `datamart_data.dim_device`
GROUP BY device_key
HAVING COUNT(*) > 1

UNION ALL

SELECT 'dim_campaign', campaign_key, COUNT(*)
FROM `datamart_data.dim_campaign`
GROUP BY campaign_key
HAVING COUNT(*) > 1

UNION ALL

SELECT 'dim_date', CAST(date_key AS STRING), COUNT(*)
FROM `datamart_data.dim_date`
GROUP BY date_key
HAVING COUNT(*) > 1;