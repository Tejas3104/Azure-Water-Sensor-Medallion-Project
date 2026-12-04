# Azure Water Quality Data Pipeline Using Medallion Architecture

![Azure](https://img.shields.io/badge/Microsoft_Azure-0089D6?style=flat&logo=microsoftazure&logoColor=white)
![Databricks](https://img.shields.io/badge/Databricks-FF3621?style=flat&logo=databricks&logoColor=white)
![PySpark](https://img.shields.io/badge/PySpark-FDEE21?style=flat&logo=apachespark&logoColor=black)
![Delta Lake](https://img.shields.io/badge/Delta_Lake-00ADD8?style=flat)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=flat&logo=mysql&logoColor=white)

## Project Overview

This project implements a data engineering pipeline using Microsoft Azure Storage and Databricks, following the **Medallion Architecture** approach.

The pipeline processes water quality data using PySpark, stores processed data in Delta tables and creates analytical datasets for reporting through an interactive Databricks SQL dashboard.

## Project Architecture

**Data Flow:**

Azure Data Lake Storage → Databricks → Bronze → Silver → Gold → Databricks SQL Dashboard

### Architecture Components

**1. Azure Storage (ADLS Gen2)**
- Created an Azure Storage Account.
- Configured a storage container.
- Uploaded the source water quality dataset.
- Connected Databricks to Azure Storage for data ingestion.

**2. Bronze Layer**
- Ingested source CSV data into Databricks.
- Stored ingested data in Delta format.

**3. Silver Layer**
- Performed data transformations and preparation.
- Created a refined dataset for analytical processing.

**4. Gold Layer**
- Created aggregated datasets for analysis.
- Implemented country-level, parameter-level and yearly analysis.

**5. Databricks SQL Dashboard**
- Developed an interactive dashboard.
- Visualized water quality observations across countries, parameters and years.

## Technologies Used

| Technology | Purpose |
|---|---|
| Microsoft Azure Storage | Cloud data storage |
| Azure Data Lake Storage Gen2 | Source dataset storage |
| Azure Databricks | Data processing platform |
| PySpark | Data ingestion and transformation |
| Python | Data engineering development |
| Delta Lake | Data storage in Delta format |
| Unity Catalog | Data and table management |
| Databricks SQL | Analytical queries and dashboards |

## Dataset Information

**Dataset:** Waterbase_v2025_1_T_WISE6_AggregatedDataByWaterBody.csv

- Total Records: 21,283
- Total Columns: 35
- Domain: Water Quality Monitoring

The dataset contains aggregated water quality observations associated with different water bodies and countries.

## Data Validation

The Azure source dataset was compared with the ingested Bronze dataset after schema alignment.

| Validation Check | Result |
|---|---:|
| Azure Source Records | 21,283 |
| Bronze Records | 21,283 |
| Records Only in Azure | 0 |
| Records Only in Bronze | 0 |
| Azure Columns | 35 |
| Bronze Columns | 35 |

**Result:** No unmatched records were found between the Azure source dataset and the aligned Bronze dataset.

## Databricks Tables

The project uses the following Delta tables in Unity Catalog:

| Layer | Table |
|---|---|
| Bronze | water_bronze |
| Bronze | water_bronze_azure |
| Silver | water_silver |
| Gold | water_gold_country |
| Gold | water_gold_parameter |
| Gold | water_gold_yearly |

## Dashboard and Analytics

An interactive dashboard was developed using Databricks SQL.

Key visualizations include:

- Water Quality Records by Country
- Top 15 Water Quality Parameters
- Yearly Water Quality Trend
- Average Measurement by Country
- Unique Water Bodies Monitored by Country
- Water Quality Records by Measurement Unit

Dashboard screenshots and SQL queries are available in the `DashBoard/` and `SQL/` directories.

## Repository Structure

```text
Azure-Water-Sensor-Medallion-Project/
│
├── DashBoard/
│   └── Dashboard screenshots and exports
│
├── Dataset/
│   └── Water quality CSV datasets
│
├── Documentation/
│   ├── README.md
│   ├── data_dictionary.md
│   ├── project_architecture.md
│   └── validation_report.md
│
├── Notebooks/
│   ├── 01_Bronze_Data_Ingestion.ipynb
│   ├── 02_Silver_Data_Transformation.ipynb
│   ├── 03_Gold_Data_Aggregation.ipynb
│   ├── Azure_Storage_Connectivity_Test.ipynb
│   └── Azure_Storage_Connectivity_Test_v2.ipynb
│
├── SQL/
│   └── dashboard_queries.sql
│
└── README.md
```

## Key Learning Outcomes

- Working with Azure Storage and ADLS Gen2.
- Connecting Azure Storage with Databricks.
- Implementing Medallion Architecture.
- Processing data using PySpark.
- Working with Delta Lake and Unity Catalog.
- Performing data validation and schema alignment.
- Creating analytical datasets using SQL.
- Building interactive dashboards in Databricks.

## Future Enhancements

- Implement automated pipeline orchestration.
- Introduce scheduled data ingestion and processing.
- Extend data quality checks.
- Integrate additional reporting and analytics capabilities.

## Security

Azure credentials, SAS tokens, storage account keys and other sensitive information are excluded from this repository.

---

**Project:** Azure Water Quality Data Pipeline Using Medallion Architecture

**Platform:** Microsoft Azure and Databricks
