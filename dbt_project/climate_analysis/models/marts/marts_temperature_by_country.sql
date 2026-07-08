{{ config(materialized='table') }}
-- Determine the most recent economic classification for each country using a window function
WITH latest_classification AS (
    SELECT DISTINCT
        country,
        LAST_VALUE(classification) OVER (
            PARTITION BY country
            ORDER BY year
            ROWS BETWEEN UNBOUNDED PRECEDING AND UNBOUNDED FOLLOWING
        ) AS latest_income_group
    FROM {{ ref('int_classification_country') }}
)

-- Calculate the average annual temperature anomaly since 1950 by country and economic class
SELECT
    t.country,
    lc.latest_income_group,
    AVG(t.temperature_anomaly) AS avg_temperature_since_1950
FROM {{ ref('int_classification_country') }} t
JOIN latest_classification lc ON t.country = lc.country
GROUP BY t.country, lc.latest_income_group
ORDER BY avg_temperature_since_1950 DESC