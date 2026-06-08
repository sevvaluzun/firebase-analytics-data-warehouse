-- Quality Check: Duplicate Event Detection
--
-- Purpose:
-- Identify duplicate event records in the staging layer.
--
-- Duplicate definition:
-- Same user_pseudo_id, event_timestamp and event_name.
--
-- Expected Result:
-- No rows returned.
--
-- Finding:
-- One duplicate event group was identified and handled
-- during fact table creation using ROW_NUMBER() deduplication.

SELECT
    user_pseudo_id,
    event_timestamp,
    event_name,
    COUNT(*) AS cnt
FROM `staging_data.stg_events`
GROUP BY 1,2,3
HAVING COUNT(*) > 1;