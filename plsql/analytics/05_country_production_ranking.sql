-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Window Function 5 - Country Production Ranking
--
-- Business Question:
-- Which countries produce the most of each crop?
--
-- Business Value:
-- Helps compare agricultural production among countries
-- and identify leading producers.

WITH country_production AS (
    SELECT
        cs.area_code_m49,
        co.country_name,
        cs.item_code_cpc,
        c.item_name,
        SUM(cs.numeric_value) AS total_production
    FROM crop_statistics cs
    JOIN countries co
        ON co.area_code_m49 = cs.area_code_m49
    JOIN crops c
        ON c.item_code_cpc = cs.item_code_cpc
    JOIN agricultural_elements ae
        ON ae.element_code = cs.element_code
    WHERE UPPER(ae.element_name) LIKE '%PRODUCTION%'
      AND cs.numeric_value IS NOT NULL
    GROUP BY
        cs.area_code_m49,
        co.country_name,
        cs.item_code_cpc,
        c.item_name
)
SELECT
    item_name AS crop,
    country_name AS country,
    ROUND(total_production, 2) AS total_production,
    RANK() OVER (
        PARTITION BY item_code_cpc
        ORDER BY total_production DESC
    ) AS country_rank
FROM country_production
ORDER BY item_name, country_rank;
