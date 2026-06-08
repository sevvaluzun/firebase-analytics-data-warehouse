-- Quality Check: Timestamp Anomaly Detection
--
-- Purpose:
-- Identify events occurring before the user's
-- first recorded touch timestamp.
--
-- Anomaly definition:
-- event_timestamp < user_first_touch_timestamp
--
-- Possible causes:
-- - Device clock issues
-- - Delayed event uploads
-- - Source data inconsistencies
--
-- Expected Result:
-- Ideally no records.
--
-- Finding:
-- 335 anomaly records were identified and flagged
-- in the staging layer.

SELECT
    user_pseudo_id,
    event_name,
    event_timestamp,
    user_first_touch_timestamp
FROM `staging_data.stg_events`
WHERE event_timestamp < user_first_touch_timestamp
ORDER BY event_timestamp;