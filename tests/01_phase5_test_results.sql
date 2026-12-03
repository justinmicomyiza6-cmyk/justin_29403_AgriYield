-- ============================================================
-- AgriYield: Phase V - PL/SQL Test Results
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Course: INSY 8311
-- PDB: B_29403_JUSTIN_AGRI_DB
-- ============================================================

-- 1. Database integrity
SELECT SYS_CONTEXT('USERENV', 'CON_NAME') AS PDB_NAME
FROM dual;

SELECT COUNT(*) AS TOTAL_OBSERVATIONS
FROM crop_statistics;

-- 2. Function tests
SELECT fn_get_country_name('646') AS COUNTRY_LOOKUP
FROM dual;

-- 3. Procedure and function compilation status
SELECT object_name, object_type, status
FROM user_objects
WHERE object_type IN ('PROCEDURE', 'FUNCTION', 'PACKAGE', 'PACKAGE BODY')
AND (object_name LIKE 'PRC_%'
     OR object_name LIKE 'FN_%'
     OR object_name = 'PKG_AGRIYIELDS')
ORDER BY object_type, object_name;

-- 4. Final table counts
SELECT
    (SELECT COUNT(*) FROM countries) AS countries,
    (SELECT COUNT(*) FROM crops) AS crops,
    (SELECT COUNT(*) FROM agricultural_elements) AS elements,
    (SELECT COUNT(*) FROM agricultural_years) AS years,
    (SELECT COUNT(*) FROM data_quality_flags) AS flags,
    (SELECT COUNT(*) FROM crop_statistics) AS observations
FROM dual;
