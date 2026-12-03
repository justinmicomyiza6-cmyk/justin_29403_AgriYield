## Phase V – Final Testing and Verification

### 1. Compilation Results

All nine PL/SQL objects compiled successfully:

- 4 standalone procedures
- 3 standalone functions
- 1 package specification
- 1 package body

All objects were verified with status `VALID` in Oracle.

### 2. Functional Testing

Testing covered successful operations, invalid inputs, missing observations, and edge cases.

| Test | Expected result | Actual result |
|---|---|---|
| Country lookup | Return country name | Rwanda |
| Average yield | Return average yield | 856.04 kg/ha |
| Observation validation | Confirm valid references | VALID |
| Invalid country | Handle missing country | ORA-20032 handled |
| Invalid crop/year average | Handle no observations | ORA-20042 handled |
| Missing validation code | Return invalid message | INVALID returned |
| Update nonexistent observation | Handle missing record | ORA-20011 handled |
| Delete with missing country | Reject missing parameter | ORA-20021 handled |
| Bulk summary for unavailable year | Return friendly message | No observations found |
| Bulk summary for 2014 | Summarize six crops | Six crop groups completed |

### 3. Bulk Processing

The explicit cursor and BULK COLLECT procedure successfully summarized yield observations for six crops in 2014. Results were reported in kg/ha.

### 4. Transaction and Rollback Verification

A transaction test demonstrated that:

1. An initial update completed successfully.
2. A second update intentionally failed with ORA-20011.
3. ROLLBACK TO SAVEPOINT reversed the successful first update.
4. Verification confirmed that the original note was restored.

**Result: Transaction rollback successful.**

### 5. Database Integrity

Final verification was performed in PDB `B_29403_JUSTIN_AGRI_DB`.

| Database table | Records |
|---|---:|
| COUNTRIES | 18 |
| CROPS | 6 |
| AGRICULTURAL_ELEMENTS | 3 |
| AGRICULTURAL_YEARS | 15 |
| DATA_QUALITY_FLAGS | 5 |
| CROP_STATISTICS | 4,041 |

The original 4,041 agricultural observations remained intact after testing.

### 6. Final Status

Phase V PL/SQL development, compilation, functional testing, bulk processing, analytical queries, exception handling, and transaction rollback verification were completed successfully.
