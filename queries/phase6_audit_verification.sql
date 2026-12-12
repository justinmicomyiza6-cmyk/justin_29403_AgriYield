
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing
-- Purpose: Verify audit records and database integrity

-- 1. Confirm current database and user
SELECT
    USER AS CONNECTED_USER,
    SYS_CONTEXT('USERENV', 'CON_NAME') AS PDB_NAME
FROM DUAL;

-- 2. Display all audit records
SELECT
    AUDIT_ID,
    DB_USERNAME,
    EVENT_TIMESTAMP,
    TABLE_NAME,
    OPERATION,
    RESULT,
    DETAILS
FROM AGRI_DML_AUDIT
ORDER BY AUDIT_ID;

-- 3. Summarize allowed and denied operations
SELECT
    OPERATION,
    RESULT,
    COUNT(*) AS TOTAL_ATTEMPTS
FROM AGRI_DML_AUDIT
GROUP BY OPERATION, RESULT
ORDER BY OPERATION, RESULT;

-- 4. Verify crop statistics record count
SELECT COUNT(*) AS TOTAL_CROP_RECORDS
FROM CROP_STATISTICS;

-- 5. Verify no temporary test holidays remain
SELECT COUNT(*) AS TEST_HOLIDAYS_REMAINING
FROM HOLIDAYS
WHERE HOLIDAY_NAME = 'Phase VI Test Holiday';
