{{ config(materialized='table') }}

-- Fetch the aggregated global temperature anomalies and CO2 emissions over time
SELECT 
    year,
    avg_temperature,
    total_emissions
FROM {{ ref ('int_temperature_co2')}}