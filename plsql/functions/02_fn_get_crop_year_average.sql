-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Function 2 - Get Crop Year Average

CREATE OR REPLACE FUNCTION fn_get_crop_year_average (
    p_item_code IN crop_statistics.item_code_cpc%TYPE,
    p_year_code IN crop_statistics.year_code%TYPE
)
RETURN NUMBER
IS
    v_average NUMBER;
BEGIN
    IF p_item_code IS NULL OR p_year_code IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Crop code and year are required.'
        );
    END IF;

    SELECT AVG(numeric_value)
    INTO v_average
    FROM crop_statistics
    WHERE item_code_cpc = p_item_code
      AND year_code = p_year_code
      AND element_code = '5412'
      AND numeric_value IS NOT NULL;

    IF v_average IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'No numeric yield observations found for this crop and year.'
        );
    END IF;

    RETURN v_average;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20099 AND -20000 THEN
            RAISE;
        ELSE
            RAISE_APPLICATION_ERROR(
                -20043,
                'Unable to calculate average yield: ' || SQLERRM
            );
        END IF;
END;
/
