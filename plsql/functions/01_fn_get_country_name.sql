-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Function 1 - Get Country Name

CREATE OR REPLACE FUNCTION fn_get_country_name (
    p_area_code IN countries.area_code_m49%TYPE
)
RETURN countries.country_name%TYPE
AS
    v_country_name countries.country_name%TYPE;
BEGIN
    IF p_area_code IS NULL THEN
        RAISE_APPLICATION_ERROR(-20031, 'Country code cannot be NULL.');
    END IF;

    SELECT country_name
    INTO v_country_name
    FROM countries
    WHERE area_code_m49 = p_area_code;

    RETURN v_country_name;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(-20032, 'Country code not found.');

    WHEN TOO_MANY_ROWS THEN
        RAISE_APPLICATION_ERROR(-20033, 'Multiple countries found for this code.');

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        END IF;

        RAISE_APPLICATION_ERROR(-20034, 'Unable to retrieve country name: ' || SQLERRM);
END;
/
