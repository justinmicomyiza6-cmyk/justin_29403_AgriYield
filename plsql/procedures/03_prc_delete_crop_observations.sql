-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Stored Procedure 3 - Delete Crop Observations

CREATE OR REPLACE PROCEDURE prc_delete_crop_observations (
    p_area_code IN crop_statistics.area_code_m49%TYPE,
    p_item_code IN crop_statistics.item_code_cpc%TYPE,
    p_deleted_count OUT NUMBER,
    p_message OUT VARCHAR2
)
AS
BEGIN
    IF p_area_code IS NULL OR p_item_code IS NULL THEN
        p_message := 'Country code and crop code are required.';
        RAISE_APPLICATION_ERROR(-20021, p_message);
    END IF;

    DELETE FROM crop_statistics
    WHERE area_code_m49 = p_area_code
      AND item_code_cpc = p_item_code;

    p_deleted_count := SQL%ROWCOUNT;

    IF p_deleted_count = 0 THEN
        p_message := 'No observations found for the selected country and crop.';
    ELSE
        p_message := p_deleted_count || ' observation(s) deleted successfully.';
    END IF;

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        END IF;

        p_message := 'Unable to delete observations: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20022, p_message);
END;
/
