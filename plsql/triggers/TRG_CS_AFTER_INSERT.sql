```sql
-- Student: Justin Micomyiza
-- Student ID: 29403
-- Group: B
-- Project: AgriYield
-- Phase VI: Advanced Programming and Auditing

CREATE OR REPLACE TRIGGER TRG_CS_AFTER_INSERT
AFTER INSERT ON CROP_STATISTICS
BEGIN
    PRC_WRITE_AGRI_AUDIT(
        SYS_CONTEXT('USERENV', 'SESSION_USER'),
        'CROP_STATISTICS',
        'INSERT',
        'ALLOWED',
        'INSERT statement completed successfully'
    );
END;
/

```