{{ config(materialized='ephemeral') }}
-- Fetch staging data for renewable energy metrics
WITH renewable AS (
    SELECT
        country,
        year,
        renewables_share_elec
    FROM {{ ref('stg_owid_energy') }}
),

-- Fetch staging data for total annual CO2 emissions
emissions AS (
    SELECT
        country,
        year,
        emissions_total
    FROM {{ ref('stg_owid_co2') }}
)

-- Merge emissions metrics with renewable electricity penetration rates
SELECT 
    e.country,
    e.year,
    e.emissions_total,
    r.renewables_share_elec
FROM emissions e 
-- Correlate energy tracking with emission levels for the corresponding country and year
LEFT JOIN renewable r 
    ON e.country = r.country
    AND e.year = r.year