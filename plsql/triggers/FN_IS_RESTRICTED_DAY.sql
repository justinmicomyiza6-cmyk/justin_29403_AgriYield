-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE FUNCTION FN_IS_RESTRICTED_DAY (
    p_check_date IN DATE
)
RETURN CHAR
IS
    v_day_number NUMBER;
    v_holiday_count NUMBER;
BEGIN
    IF p_check_date IS NULL THEN
        RAISE_APPLICATION_ERROR(-20061, 'Check date cannot be NULL.');
    END IF;

    -- Monday=1 through Sunday=7, independent of NLS settings
    v_day_number := TRUNC(p_check_date) - TRUNC(p_check_date, 'IW') + 1;

    IF v_day_number BETWEEN 1 AND 5 THEN
        RETURN 'Y';
    END IF;

    SELECT COUNT(*)
    INTO v_holiday_count
    FROM HOLIDAYS
    WHERE HOLIDAY_DATE >= TRUNC(p_check_date)
      AND HOLIDAY_DATE < TRUNC(p_check_date) + 1;

    IF v_holiday_count > 0 THEN
        RETURN 'Y';
    END IF;

    RETURN 'N';
END;
/