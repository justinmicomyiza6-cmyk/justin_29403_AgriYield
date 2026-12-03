-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Function 2 - Get Crop Year Average

CREATE OR REPLACE FUNCTION fn_get_crop_year_average (
    p_item_code IN crops.item_code_cpc%TYPE,
    p_year_code IN agricultural_years.year_code%TYPE
)
RETURN NUMBER
AS
    v_average NUMBER;
BEGIN
    IF p_item_code IS NULL OR p_year_code IS NULL THEN
        RAISE_APPLICATION_ERROR(-20041, 'Crop code and year are required.');
    END IF;

    SELECT AVG(cs.numeric_value)
    INTO v_average
    FROM crop_statistics cs
    WHERE cs.item_code_cpc = p_item_code
      AND cs.year_code = p_year_code
      AND cs.numeric_value IS NOT NULL;

    IF v_average IS NULL THEN
        RAISE_APPLICATION_ERROR(-20042, 'No numeric observations found for this crop and year.');
    END IF;

    RETURN v_average;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        END IF;

        RAISE_APPLICATION_ERROR(-20043, 'Unable to calculate crop year average: ' || SQLERRM);
END;
/
