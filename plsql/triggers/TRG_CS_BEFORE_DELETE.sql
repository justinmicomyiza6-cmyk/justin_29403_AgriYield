```sql
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE TRIGGER TRG_CS_BEFORE_DELETE
BEFORE DELETE ON CROP_STATISTICS
BEGIN
    IF SYS_CONTEXT('USERENV', 'SESSION_USER') = 'AGRI_EMPLOYEE'
       AND FN_IS_RESTRICTED_DAY(FN_GET_EFFECTIVE_DATE()) = 'Y'
    THEN
        PRC_WRITE_AGRI_AUDIT(
            SYS_CONTEXT('USERENV', 'SESSION_USER'),
            'CROP_STATISTICS', 'DELETE', 'DENIED',
            'Weekday or public holiday restriction'
        );

        RAISE_APPLICATION_ERROR(
            -20072,
            'DELETE denied: employees cannot modify crop statistics on weekdays or public holidays.'
        );
    END IF;
END;
/
```