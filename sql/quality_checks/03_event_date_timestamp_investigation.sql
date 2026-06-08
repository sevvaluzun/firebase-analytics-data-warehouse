-- Data Profiling: Event Date vs Event Timestamp
--
-- Purpose:
-- Investigate whether event_date aligns with event_timestamp
-- after applying device timezone offset.
--
-- Finding:
-- Some records still show mismatches, indicating that event_date
-- should be preserved as source-provided date and event_timestamp_date
-- should be derived separately in the fact table.

SELECT
  COUNT(*) AS true_date_mismatch
FROM `staging_data.stg_events`
WHERE event_date != DATE(
  TIMESTAMP_ADD(
    event_timestamp,
    INTERVAL device_tz_offset SECOND
  )
);
