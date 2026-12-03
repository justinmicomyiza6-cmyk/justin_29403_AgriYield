
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Stored Procedure 2 - Update Crop Observation

CREATE OR REPLACE PROCEDURE prc_update_crop_observation (
    p_area_code IN crop_statistics.area_code_m49%TYPE,
    p_item_code IN crop_statistics.item_code_cpc%TYPE,
    p_element_code IN crop_statistics.element_code%TYPE,
    p_year_code IN crop_statistics.year_code%TYPE,
    p_numeric_value IN crop_statistics.numeric_value%TYPE,
    p_flag_code IN crop_statistics.flag_code%TYPE,
    p_note IN crop_statistics.note%TYPE,
    p_message OUT VARCHAR2
)
AS
BEGIN
    UPDATE crop_statistics
    SET numeric_value = p_numeric_value,
        flag_code = p_flag_code,
        note = p_note
    WHERE area_code_m49 = p_area_code
      AND item_code_cpc = p_item_code
      AND element_code = p_element_code
      AND year_code = p_year_code;

    IF SQL%ROWCOUNT = 0 THEN
        p_message := 'Observation not found.';
        RAISE_APPLICATION_ERROR(-20011, p_message);
    END IF;

    p_message := 'Agricultural observation updated successfully.';

EXCEPTION
    WHEN DUP_VAL_ON_INDEX THEN
        p_message := 'Duplicate observation detected.';
        RAISE_APPLICATION_ERROR(-20012, p_message);

    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        END IF;

        p_message := 'Unable to update observation: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20013, p_message);
END;
/
