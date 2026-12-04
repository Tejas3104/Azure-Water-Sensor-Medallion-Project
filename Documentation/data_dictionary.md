# Data Dictionary

## Dataset Information

**Dataset:** Waterbase_v2025_1_T_WISE6_AggregatedDataByWaterBody.csv

**Total Records:** 21,283

**Total Columns:** 35

**Description:** Water quality observations aggregated by water body.

## Important Columns

| Column | Description |
|---|---|
| countryCode | Country identifier |
| waterBodyIdentifier | Water body identifier |
| observedPropertyDeterminandCode | Water quality parameter code |
| observedPropertyDeterminandLabel | Water quality parameter name |
| phenomenonTimeReferenceYear | Reference year of observation |
| resultMeanValue | Mean measurement value |
| resultMedianValue | Median measurement value |
| resultMaximumValue | Maximum measurement value |
| resultUom | Measurement unit |

## Data Storage

The dataset is ingested into Databricks and stored in Delta tables across the Bronze, Silver and Gold layers.

**Note:** Refer to the original dataset documentation for complete definitions and units of all 35 columns.