{{ config(materialized='ephemeral') }}
-- Aggregate average temperature anomalies globally on an annual basis
WITH temperature AS(
    SELECT
        year,
        AVG(temperature_anomaly) AS avg_temperature
    FROM {{ ref('stg_temperature_anomalies') }}
    GROUP BY year

),

-- Aggregate total global CO2 emissions on an annual basis
emissions AS(
    SELECT 
        year,
        SUM(emissions_total) AS total_emissions
    FROM {{ ref('stg_owid_co2') }}
    GROUP BY year
)

-- Combine the annual global metrics to study climate trends and correlation over time
SELECT 
    t.year,
    t.avg_temperature,
    e.total_emissions
FROM temperature t 
JOIN emissions e ON t.year = e.year