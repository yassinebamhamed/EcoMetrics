{{ config(materialized='table') }}
-- Extract country-level annual CO2 emissions alongside renewable energy shares in electricity
SELECT
    country,
    year,
    emissions_total,
    renewables_share_elec
FROM {{ ref('int_renewable_emissions') }}