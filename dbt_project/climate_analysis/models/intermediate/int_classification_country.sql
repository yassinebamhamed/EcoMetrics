{{ config(materialized='ephemeral') }}

-- Gather cleaned staging metrics for consolidation
WITH temperature AS(
    SELECT
        country,
        year,
        temperature_anomaly
    FROM {{ ref('stg_temperature_anomalies') }}
    
),
emissions AS(
    SELECT 
        country,
        year,
        emissions_total 
    FROM {{ ref('stg_owid_co2') }}
),
classification AS(
    SELECT 
        country,
        year,
        classification  
    FROM {{ ref('stg_country_classification') }}
)

-- Consolidate emissions, temperature anomalies, and classifications into a single dataset
SELECT
    e.country,
    e.year,
    e.emissions_total,
    t.temperature_anomaly,
    c.classification
FROM emissions e
-- Correlate temperature variations for the same country and time frame
LEFT JOIN temperature t
    ON e.country =t.country
    AND e.year = t.year
-- Append regional/economic context based on country profiles
LEFT JOIN classification c
    ON e.country = c.country
    AND e.year = c.year