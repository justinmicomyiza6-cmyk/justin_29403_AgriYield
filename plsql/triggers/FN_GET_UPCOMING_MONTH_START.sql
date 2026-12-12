-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE FUNCTION FN_GET_UPCOMING_MONTH_START (
    p_reference_date IN DATE DEFAULT SYSDATE
)
RETURN DATE
IS
BEGIN
    RETURN ADD_MONTHS(TRUNC(p_reference_date, 'MM'), 1);
END;
/