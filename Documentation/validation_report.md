# Data Validation Report

## Objective
To validate the consistency of the dataset stored in Azure and the data ingested into Databricks.

## Source Dataset
- Records: 21,283
- Columns: 35

## Validation Results

| Validation Check | Result |
|---|---:|
| Azure source record count | 21,283 |
| Bronze record count | 21,283 |
| Records only in Azure | 0 |
| Records only in Bronze | 0 |
| Azure column count | 35 |
| Bronze column count | 35 |

## Schema Validation
The Azure source data and Bronze data had matching column names and counts. Some datatype differences were identified and handled through schema alignment before comparison.

## Conclusion
The validation confirmed that the Azure source dataset and the aligned Bronze dataset contained the same records, with no unmatched records found in either direction.

The validation supports the consistency of the ingested dataset.