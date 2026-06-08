-- adım 1 ods katmanı
CREATE OR REPLACE TABLE `ods_data.events_raw` AS
SELECT * FROM `firebase-public-project.analytics_153293282.events_20181003`