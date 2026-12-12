```sql
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE TRIGGER TRG_CS_AFTER_DELETE
AFTER DELETE ON CROP_STATISTICS
BEGIN
    PRC_WRITE_AGRI_AUDIT(
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        'CROP_STATISTICS',
        'DELETE',
        'ALLOWED',
        'DELETE statement completed successfully'
    );
END;
/
```