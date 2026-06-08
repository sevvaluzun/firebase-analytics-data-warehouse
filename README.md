# Firebase Analytics Data Warehouse

End-to-end data warehouse project built on Firebase Analytics event data using Google BigQuery.

The project transforms raw event logs into an analytics-ready Star Schema model through ODS, Staging, and Data Mart layers while applying data quality validations, duplicate detection, and timestamp anomaly analysis.

## Dataset

This project uses the Firebase Analytics public dataset available in Google BigQuery.

### Source Table

`firebase-public-project.analytics_153293282.events_20181003`

The dataset contains mobile game event logs including user interactions, device information, campaign attribution data, and custom event parameters.

The objective of the project is to transform raw event-level data into a structured dimensional model that supports analytical reporting and business intelligence use cases.
