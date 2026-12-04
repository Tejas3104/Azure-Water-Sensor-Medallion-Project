
-- 1. Water Quality Records by Country

SELECT
    CAST(countryCode AS STRING) AS country,
    COUNT(*) AS total_records
FROM workspace.default.water_bronze_azure
GROUP BY countryCode
ORDER BY total_records DESC;


-- 2. Top 15 Water Quality Parameters

SELECT
    observedPropertyDeterminandLabel AS parameter,
    COUNT(*) AS total_records
FROM workspace.default.water_bronze_azure
WHERE observedPropertyDeterminandLabel IS NOT NULL
GROUP BY observedPropertyDeterminandLabel
ORDER BY total_records DESC
LIMIT 15;


-- 3. Yearly Water Quality Trend

SELECT
    phenomenonTimeReferenceYear AS year,
    COUNT(*) AS total_records,
    AVG(resultMeanValue) AS average_measurement
FROM workspace.default.water_bronze_azure
WHERE phenomenonTimeReferenceYear IS NOT NULL
GROUP BY phenomenonTimeReferenceYear
ORDER BY year;


-- 4. Average Measurement by Country

SELECT
    countryCode AS country,
    average_measurement
FROM workspace.default.water_gold_country
ORDER BY average_measurement DESC;


-- 5. Unique Water Bodies Monitored by Country

SELECT
    countryCode AS country,
    unique_water_bodies
FROM workspace.default.water_gold_country
ORDER BY unique_water_bodies DESC;


-- 6. Water Quality Records by Measurement Unit

SELECT
    resultUom AS measurement_unit,
    COUNT(*) AS total_records
FROM workspace.default.water_bronze_azure
WHERE resultUom IS NOT NULL
GROUP BY resultUom
ORDER BY total_records DESC
LIMIT 15;
