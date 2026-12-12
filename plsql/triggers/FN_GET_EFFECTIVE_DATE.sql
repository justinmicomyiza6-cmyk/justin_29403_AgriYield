-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE FUNCTION FN_GET_EFFECTIVE_DATE
RETURN DATE
IS
    v_test_date DATE;
BEGIN
    SELECT test_date
    INTO v_test_date
    FROM PHASE6_CONTROL
    WHERE control_id = 1;

    RETURN NVL(v_test_date, SYSDATE);
END;
/