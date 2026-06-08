-- Quality Check: Fact Table Primary Key Validation
--
-- Purpose:
-- Verify that event_key uniquely identifies every record
-- in fact_events.
--
-- Expected Result:
-- total_rows = distinct_event_keys

SELECT
    COUNT(*) AS total_rows,
    COUNT(DISTINCT event_key) AS distinct_event_keys
FROM `datamart_data.fact_events`;