-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Function 3 - Validate Observation

CREATE OR REPLACE FUNCTION fn_validate_observation (
    p_area_code IN crop_statistics.area_code_m49%TYPE,
    p_item_code IN crop_statistics.item_code_cpc%TYPE,
    p_element_code IN crop_statistics.element_code%TYPE,
    p_year_code IN crop_statistics.year_code%TYPE
)
RETURN VARCHAR2
AS
    v_count NUMBER;
BEGIN
    IF p_area_code IS NULL
       OR p_item_code IS NULL
       OR p_element_code IS NULL
       OR p_year_code IS NULL THEN
        RETURN 'INVALID: Required observation code is missing.';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM countries
    WHERE area_code_m49 = p_area_code;

    IF v_count = 0 THEN
        RETURN 'INVALID: Country code does not exist.';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM crops
    WHERE item_code_cpc = p_item_code;

    IF v_count = 0 THEN
        RETURN 'INVALID: Crop code does not exist.';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM agricultural_elements
    WHERE element_code = p_element_code;

    IF v_count = 0 THEN
        RETURN 'INVALID: Element code does not exist.';
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM agricultural_years
    WHERE year_code = p_year_code;

    IF v_count = 0 THEN
        RETURN 'INVALID: Year code does not exist.';
    END IF;

    RETURN 'VALID: All observation reference codes exist.';

EXCEPTION
    WHEN OTHERS THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Unable to validate observation: ' || SQLERRM
        );
END;
/
