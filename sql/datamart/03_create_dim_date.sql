--fact dim_date
CREATE OR REPLACE TABLE `datamart_data.dim_date` AS
SELECT
  CAST(FORMAT_DATE('%Y%m%d', date_day) AS INT64) AS date_key,
  date_day AS full_date,
  EXTRACT(YEAR FROM date_day) AS year,
  EXTRACT(QUARTER FROM date_day) AS quarter,
  EXTRACT(MONTH FROM date_day) AS month,
  FORMAT_DATE('%B', date_day) AS month_name,
  EXTRACT(DAY FROM date_day) AS day,
  EXTRACT(DAYOFWEEK FROM date_day) AS day_of_week,
  FORMAT_DATE('%A', date_day) AS day_name,
  EXTRACT(WEEK FROM date_day) AS week_of_year
FROM UNNEST(
  GENERATE_DATE_ARRAY(
    (SELECT MIN(event_date) FROM `staging_data.stg_events`),
    (SELECT MAX(event_date) FROM `staging_data.stg_events`)
  )
) AS date_day;