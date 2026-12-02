
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Stored Procedure 1 - Add Crop Observation

CREATE OR REPLACE PROCEDURE prc_add_crop_observation (
    p_area_code IN crop_statistics.area_code_m49%TYPE,
    p_item_code IN crop_statistics.item_code_cpc%TYPE,
    p_element_code IN crop_statistics.element_code%TYPE,
    p_year_code IN crop_statistics.year_code%TYPE,
    p_flag_code IN crop_statistics.flag_code%TYPE,
    p_numeric_value IN crop_statistics.numeric_value%TYPE,
    p_note IN crop_statistics.note%TYPE,
    p_message OUT VARCHAR2
)
AS
    e_fk_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_fk_violation, -2291);

    e_check_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_check_violation, -2290);

    e_not_null EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_not_null, -1400);
BEGIN
    INSERT INTO crop_statistics (
        area_code_m49,
        item_code_cpc,
        element_code,
        year_code,
        flag_code,
        numeric_value,
        note
    )
    VALUES (
        p_area_code,
        p_item_code,
        p_element_code,
        p_year_code,
        p_flag_code,
        p_numeric_value,
        p_note
    );

    p_message := 'Agricultural observation inserted successfully.';

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        p_message := 'An observation with this key already exists.';
        RAISE_APPLICATION_ERROR(-20001, p_message);

    WHEN e_fk_violation THEN
        p_message := 'Invalid country, crop, element, year, or quality flag.';
        RAISE_APPLICATION_ERROR(-20002, p_message);

    WHEN e_check_violation THEN
        p_message := 'Invalid numeric value. The value must not be negative.';
        RAISE_APPLICATION_ERROR(-20003, p_message);

    WHEN e_not_null THEN
        p_message := 'A required observation field is missing.';
        RAISE_APPLICATION_ERROR(-20004, p_message);

    WHEN OTHERS THEN
        p_message := 'Unexpected error: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20005, p_message);
END;
/
