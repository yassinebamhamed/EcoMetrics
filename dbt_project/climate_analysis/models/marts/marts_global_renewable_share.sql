{{ config(materialized='table') }}
-- Calculate the average renewable energy share in electricity generation on an annual basis
SELECT 
    year,
    AVG(renewables_share_elec) AS avg_renewables_share_elec
FROM {{ref('int_renewable_emissions')}}
GROUP BY year