-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Window Function 4 - Three-Year Moving Average
--
-- Business Question:
-- What is the three-year moving average of crop production?
--
-- Business Value:
-- Smooths annual fluctuations and helps identify underlying production trends.

WITH yearly_production AS (
    SELECT
        cs.item_code_cpc,
        c.item_name,
        cs.year_code,
        SUM(cs.numeric_value) AS total_production
    FROM crop_statistics cs
    JOIN crops c
        ON c.item_code_cpc = cs.item_code_cpc
    JOIN agricultural_elements ae
        ON ae.element_code = cs.element_code
    WHERE UPPER(ae.element_name) LIKE '%PRODUCTION%'
      AND cs.numeric_value IS NOT NULL
    GROUP BY cs.item_code_cpc, c.item_name, cs.year_code
)
SELECT
    item_name AS crop,
    year_code AS year,
    ROUND(total_production, 2) AS yearly_production,
    ROUND(
        AVG(total_production) OVER (
            PARTITION BY item_code_cpc
            ORDER BY year_code
            ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
        ), 2
    ) AS moving_average_3_year
FROM yearly_production
ORDER BY item_name, year_code;
