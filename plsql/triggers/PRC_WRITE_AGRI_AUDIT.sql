-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE PROCEDURE PRC_WRITE_AGRI_AUDIT (
    p_username  IN VARCHAR2,
    p_table     IN VARCHAR2,
    p_operation IN VARCHAR2,
    p_result    IN VARCHAR2,
    p_details   IN VARCHAR2 DEFAULT NULL
)
IS
    PRAGMA AUTONOMOUS_TRANSACTION;
BEGIN
    INSERT INTO AGRI_DML_AUDIT (
        DB_USERNAME,
        EVENT_TIMESTAMP,
        TABLE_NAME,
        OPERATION,
        RESULT,
        DETAILS
    )
    VALUES (
        p_username,
        SYSTIMESTAMP,
        p_table,
        p_operation,
        p_result,
        p_details
    );

    COMMIT;
EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK;
        RAISE;
END;
/