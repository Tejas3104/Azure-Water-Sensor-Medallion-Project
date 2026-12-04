# Project Architecture

## Project Overview
This project implements a data pipeline using Azure Storage and Databricks following the Medallion Architecture approach.

## Architecture Components

### 1. Azure Data Lake Storage Gen2
- Stores the source water quality CSV dataset.
- Acts as the cloud storage layer for the project.

### 2. Bronze Layer
- Ingests the source dataset into Databricks.
- Stores the raw ingested data in Delta format.

### 3. Silver Layer
- Processes and transforms the Bronze data.
- Provides a refined dataset for further analysis.

### 4. Gold Layer
- Creates aggregated datasets for analytical use.
- Includes country-level, parameter-level and yearly analysis.

### 5. Databricks SQL Dashboard
- Uses processed data for reporting.
- Presents water quality observations through interactive visualizations.

## Data Flow

Source CSV → Azure Data Lake Storage → Bronze → Silver → Gold → Databricks SQL Dashboard

## Technologies
Azure Storage, Azure Databricks Free Edition, PySpark, Delta Lake, Unity Catalog and SQL.