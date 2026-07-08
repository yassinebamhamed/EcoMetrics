{{ config(materialized='view') }}
-- Reference the raw staging source for annual temperature anomalies
WITH source AS (
    SELECT * FROM {{ source('climate_raw' , 'annual_temperature_anomalies')}} 
)

SELECT 
    entity AS country,
    code AS iso_code,
    year,
    temperature_anomaly 
FROM source
-- Filter records starting from 1950 and apply data cleansing steps
WHERE year >= 1950
    -- Ensure a valid, non-empty ISO code exists for every record
    AND iso_code IS NOT NULL
    AND iso_code != ''
    -- Exclude custom OWID codes used for regions or data groups rather than distinct countries
    AND iso_code NOT LIKE 'OWID_%'
    -- Exclude continental, regional, economic, and income-based aggregations to isolate sovereign nations
    AND country NOT IN ('World', 'Asia', 'Europe', 'Africa', 'North America', 
                        'South America', 'Oceania', 'High-income countries',
                        'Low-income countries', 'Lower-middle-income countries',
                        'Upper-middle-income countries', 'European Union (27)',
                        'European Union (28)', 'OECD (GCP)', 'Non-OECD (GCP)')