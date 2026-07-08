{{ config(materialized='table') }}
-- Identify the most recent income classification for each country using a window function
WITH latest_classification AS (
    SELECT DISTINCT
        country,
        LAST_VALUE(classification) OVER(
            PARTITION BY country
            ORDER BY year
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) AS latest_income_group
        FROM {{ ref ('int_classification_country')}}
)

-- Aggregate cumulative CO2 emissions since 1950 grouped by country and their latest economic class
SELECT 
    e.country,
    lc.latest_income_group,
    SUM(e.emissions_total) AS total_emissions_since_1950
FROM {{ ref('int_classification_country') }} e
JOIN latest_classification lc ON e.country=lc.country
GROUP BY e.country, lc.latest_income_group
ORDER BY total_emissions_since_1950 DESC