-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Window Function 1 - Crop Yield Ranking
--
-- Business Question:
-- Which crops have the highest average yield in each year?
--
-- Business Value:
-- Helps agricultural decision-makers identify high-yielding crops.

SELECT
    ay.year_code AS year,
    c.item_name AS crop,
    ROUND(AVG(cs.numeric_value), 2) AS average_yield,
    RANK() OVER (
        PARTITION BY ay.year_code
        ORDER BY AVG(cs.numeric_value) DESC
    ) AS yield_rank
FROM crop_statistics cs
JOIN crops c
    ON c.item_code_cpc = cs.item_code_cpc
JOIN agricultural_elements ae
    ON ae.element_code = cs.element_code
JOIN agricultural_years ay
    ON ay.year_code = cs.year_code
WHERE UPPER(ae.element_name) LIKE '%YIELD%'
  AND cs.numeric_value IS NOT NULL
GROUP BY ay.year_code, c.item_name
ORDER BY ay.year_code, yield_rank;
