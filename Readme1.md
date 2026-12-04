# Azure Water Quality Data Pipeline Using Medallion Architecture

## Project Overview

This project implements an end-to-end data engineering pipeline using Microsoft Azure Storage and Databricks, following the Medallion Architecture approach.

The project processes water quality data using PySpark, stores the processed data in Delta tables and creates analytical datasets for visualization through a Databricks SQL dashboard.

## Architecture

**Data Flow:**

Azure Storage → Databricks → Bronze → Silver → Gold → Databricks SQL Dashboard

### Architecture Components

1. **Azure Storage (ADLS Gen2)**
   - Created an Azure Storage Account.
   - Created a storage container.
   - Uploaded the source water quality CSV dataset.
   - Connected Databricks to Azure Storage for data access.

2. **Bronze Layer**
   - Ingested source data into Databricks.
   - Stored raw ingested data in Delta format.

3. **Silver Layer**
   - Performed data cleaning and transformations.
   - Prepared refined data for analytical processing.

4. **Gold Layer**
   - Created aggregated datasets for analysis.
   - Implemented country-level, parameter-level and yearly analysis.

5. **Databricks SQL Dashboard**
   - Created interactive visualizations.
   - Analyzed water quality observations across countries, parameters and years.

## Technologies Used

- Microsoft Azure Storage
- Azure Data Lake Storage Gen2
- Azure Databricks Free Edition
- PySpark
- Python
- Delta Lake
- Unity Catalog
- Databricks SQL

## Dataset Information

**Dataset:** Waterbase_v2025_1_T_WISE6_AggregatedDataByWaterBody.csv

- Total Records: 21,283
- Total Columns: 35
- Domain: Water Quality Monitoring

The dataset contains aggregated water quality observations associated with different water bodies and countries.

## Data Validation

The Azure source dataset was compared against the ingested Bronze dataset.

| Validation Check | Result |
|---|---:|
| Azure Source Records | 21,283 |
| Bronze Records | 21,283 |
| Records Only in Azure | 0 |
| Records Only in Bronze | 0 |
| Total Columns | 35 |

The validation confirmed that no unmatched records were found after schema alignment.

## Dashboard

An interactive Databricks SQL dashboard was developed to analyze:

- Water quality records by country
- Top 15 water quality parameters
- Yearly water quality trends
- Average measurements by country
- Unique water bodies monitored by country
- Records by measurement unit

Dashboard screenshots are available in the `dashboard/screenshots/` directory.

## Repository Structure

```text
Water_Sensor_Medallion_Project/
│
├── notebooks/        # Databricks notebooks
├── dataset/          # Source dataset
├── documentation/    # Project documentation
├── dashboard/        # Dashboard queries and screenshots
├── sql/              # SQL scripts
└── README.md         # Main project documentation
```

## Key Learning Outcomes

- Working with Azure Storage and cloud data access.
- Connecting Databricks with Azure Storage.
- Implementing Medallion Architecture.
- Processing data using PySpark.
- Working with Delta Lake and Unity Catalog.
- Performing data validation.
- Building analytical datasets and Databricks SQL dashboards.

## Security

No Azure credentials, SAS tokens, storage account keys or other secrets should be committed to this repository.

## Future Enhancements

- Implement automated pipeline orchestration.
- Introduce scheduled data ingestion and processing.
- Extend data quality checks.
- Integrate additional reporting and analytics capabilities.