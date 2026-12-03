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
IS
    CURSOR cur_crop_summary IS
        SELECT
            c.item_name,
            COUNT(cs.numeric_value) AS observations,
            AVG(cs.numeric_value) AS average_yield
        FROM crop_statistics cs
        JOIN crops c
          ON c.item_code_cpc = cs.item_code_cpc
        WHERE cs.year_code = p_year_code
          AND cs.element_code = '5412'
          AND cs.numeric_value IS NOT NULL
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
        p_message := 'No crop yield observations found for the selected year.';
        DBMS_OUTPUT.PUT_LINE(p_message);
        RETURN;
    END IF;

    FOR i IN 1 .. v_summary.COUNT LOOP
        DBMS_OUTPUT.PUT_LINE(
            v_summary(i).item_name ||
            ' | Yield observations: ' ||
            v_summary(i).observations ||
            ' | Average yield (kg/ha): ' ||
            ROUND(v_summary(i).average_yield, 2)
        );
    END LOOP;

    p_message := 'Bulk yield summary completed. Crop groups: ' ||
                 v_summary.COUNT;

    DBMS_OUTPUT.PUT_LINE('RESULT: ' || p_message);

EXCEPTION
    WHEN OTHERS THEN
        IF cur_crop_summary%ISOPEN THEN
            CLOSE cur_crop_summary;
        END IF;

        p_message := 'Bulk yield summary failed: ' || SQLERRM;
        RAISE_APPLICATION_ERROR(-20072, p_message);
END;
/
