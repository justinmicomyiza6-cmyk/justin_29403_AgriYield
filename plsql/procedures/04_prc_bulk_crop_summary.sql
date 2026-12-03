-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield - Crop Yield Analysis and Agricultural Decision Support System
-- Course: INSY 8311
-- Phase V: Explicit Cursor and BULK COLLECT

CREATE OR REPLACE PROCEDURE prc_bulk_crop_summary (
    p_year_code IN agricultural_years.year_code%TYPE,
    p_message OUT VARCHAR2
)
AS
    CURSOR cur_crop_summary IS
        SELECT c.item_name,
               COUNT(cs.numeric_value) AS observation_count,
               ROUND(AVG(cs.numeric_value), 2) AS average_value
        FROM crop_statistics cs
        JOIN crops c
          ON c.item_code_cpc = cs.item_code_cpc
        WHERE cs.year_code = p_year_code
        GROUP BY c.item_name
        ORDER BY c.item_name;

    TYPE t_summary_tab IS TABLE OF cur_crop_summary%ROWTYPE;
    v_summary t_summary_tab;
BEGIN
    IF p_year_code IS NULL THEN
        RAISE_APPLICATION_ERROR(-20071, 'Year code is required.');
    END IF;

    OPEN cur_crop_summary;
    FETCH cur_crop_summary BULK COLLECT INTO v_summary;
    CLOSE cur_crop_summary;

    IF v_summary.COUNT = 0 THEN
        p_message := 'No crop observations found for the selected year.';
        RETURN;
    END IF;

    FOR i IN 1 .. v_summary.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(
            v_summary(i).item_name ||
            ' | Observations: ' || v_summary(i).observation_count ||
            ' | Average: ' || NVL(TO_CHAR(v_summary(i).average_value), 'N/A')
        );
    END LOOP;

    p_message := 'Bulk crop summary completed. Crop groups: ' || v_summary.COUNT;

EXCEPTION
    WHEN OTHERS THEN
        IF cur_crop_summary%ISOPEN THEN
            CLOSE cur_crop_summary;
        END IF;

        IF SQLCODE BETWEEN -20999 AND -20000 THEN
            RAISE;
        END IF;

        p_message := 'Unable to generate bulk crop summary: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20072, p_message);
END;
/
