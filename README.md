# Firebase Analytics Data Warehouse

End-to-end data warehouse project built on Firebase Analytics event data using Google BigQuery.

The project transforms raw event logs into an analytics-ready Star Schema model through ODS, Staging, and Data Mart layers while applying data quality validations, duplicate detection, and timestamp anomaly analysis.

## Dataset

This project uses the Firebase Analytics public dataset available in Google BigQuery.

### Source Table

`firebase-public-project.analytics_153293282.events_20181003`

The dataset contains mobile game event logs including user interactions, device information, campaign attribution data, and custom event parameters.

The objective of the project is to transform raw event-level data into a structured dimensional model that supports analytical reporting and business intelligence use cases.

## Architecture

![Architecture](docs/architecture.png)

The project follows a layered data warehouse architecture consisting of ODS, Staging, and Data Mart layers.

- ODS layer stores raw Firebase events.
- Staging layer applies data cleansing and business transformations.
- Data Mart layer delivers an analytics-ready Star Schema model.

## Star Schema

![Star Schema](docs/star_schema.png)

The analytical model consists of one fact table and four dimension tables.

- fact_events
- dim_date
- dim_user
- dim_device
- dim_campaign


## Data Quality Checks

The following data quality validations were performed during the transformation process:

- Duplicate event detection
- Timestamp anomaly detection
- Event date and timestamp consistency checks
- Dimension key uniqueness validation
- Fact table primary key validation
- Foreign key validation

Quality check SQL scripts are available in the `sql/quality_checks` directory.

## Data Dictionary

Detailed column-level documentation is available in:

`docs/data_dictionary.md`

## Project Structure

```text
firebase-analytics-data-warehouse/
│
├── README.md
│
├── docs/
│   ├── architecture.png
│   ├── star_schema.png
│   └── data_dictionary.md
│
└── sql/
    ├── ods/
    ├── staging/
    ├── datamart/
    └── quality_checks/
```

## Technologies

- Google BigQuery
- SQL
- Star Schema Modeling
- Dimensional Modeling
- Data Quality Validation

## Key Findings

- 335 timestamp anomalies identified
- Duplicate events detected and removed