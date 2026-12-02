# AgriYield — Phase V: PL/SQL Development

## Student Information

- **Student:** Justin Micomyiza
- **Student ID:** 29403
- **Group:** B
- **Course:** INSY 8311 – Database Development with PL/SQL
- **Project:** AgriYield: Crop Yield Analysis and Agricultural Decision Support System
- **Academic Year:** 2026–2027

## 1. Project Overview

AgriYield is an agricultural decision support system built using Oracle Database and PL/SQL. It stores and analyzes crop production, harvested area, and yield observations for countries in Eastern Africa from 2010 to 2024.

Phase V implements database business logic using stored procedures, functions, packages, explicit cursors, bulk processing, exception handling, transaction control, and analytical window functions.

## 2. Design Questions

### Question 1: Which business problem does each procedure and function solve, and why should that logic live in the database rather than in the application?

The procedures will perform important data-management operations:

1. `prc_add_crop_observation` — inserts a new agricultural observation.
2. `prc_update_crop_observation` — updates an existing observation.
3. `prc_delete_crop_observations` — deletes observations associated with a specified crop.

The functions will provide reusable business information:

1. `fn_get_country_name` — retrieves a country name using its geographical code.
2. `fn_get_crop_year_average` — calculates the average value for a crop, year, and measurement element.
3. `fn_validate_observation` — checks whether an observation has valid reference records and an acceptable numeric value.

This logic belongs in the database because it operates directly on AgriYield tables. Centralizing the rules helps maintain data integrity and makes the operations reusable by different applications.

### Question 2: How will your code keep working if the data type or size of a column changes later?

The implementation will use Oracle's `%TYPE` and `%ROWTYPE` attributes to anchor PL/SQL variables and parameters to existing table columns and rows.

For example:

- `countries.area_code_m49%TYPE`
- `crop_statistics.numeric_value%TYPE`
- `crop_statistics%ROWTYPE`

This reduces dependence on manually repeated data types and helps the code adapt when column definitions change.

### Question 3: Which values in your code might change in the future, and how will you avoid writing them directly into the code?

Values that may change include crop names, country names, measurement elements, years, and data quality descriptions.

The implementation will retrieve these values from the appropriate reference tables instead of maintaining unnecessary hard-coded lists.

For example, measurement element codes will be identified through `AGRICULTURAL_ELEMENTS`, rather than assuming that a particular numeric code will always represent Yield or Production.

### Question 4: Which Oracle errors can each subprogram raise, and how will you turn them into messages a user can understand?

Potential errors include:

- `ORA-00001`: duplicate primary or unique key.
- `ORA-01400`: attempt to insert NULL into a required column.
- `ORA-02291`: missing parent record for a foreign key.
- `ORA-02290`: check constraint violation.
- `NO_DATA_FOUND`: requested record does not exist.
- `TOO_MANY_ROWS`: a lookup unexpectedly returns multiple records.

Each subprogram will use exception handling for expected errors. Where necessary, custom exceptions and `RAISE_APPLICATION_ERROR` will provide understandable messages.

Unexpected errors will be handled using `WHEN OTHERS`, with the original error information preserved or reported appropriately.

### Question 5: Where should each COMMIT happen: inside the procedure or in the program that calls it? Why?

The procedures will not commit transactions automatically.

The calling program or test script will control `COMMIT` and `ROLLBACK`. This gives the caller control over multiple related operations and allows all changes to succeed or fail together.

`SAVEPOINT` will be used when a process needs a partial rollback. This approach supports transaction safety and makes failed-operation testing possible.

### Question 6: What does each window-function result tell you about your business, and what decision could someone make from it?

The project will use the following analytical questions:

1. **Crop ranking:** Rank crops by their production values within each year to identify the leading crops.
2. **Year-to-year comparison:** Use `LAG` to compare a crop's current observation with its previous year's observation.
3. **Running production total:** Use a cumulative window calculation to understand how production accumulates over time.
4. **Moving average:** Calculate a moving average of crop yield to identify trends and reduce the effect of individual fluctuations.
5. **Country ranking:** Rank countries by crop yield to identify stronger and weaker agricultural performance.

These analyses can help users identify trends, compare performance, and support agricultural planning.

### Question 7: How will you prove that every object you created compiled without errors?

Compilation will be checked using Oracle's `USER_OBJECTS` and `USER_ERRORS` data dictionary views.

The tests will confirm that procedures, functions, package specifications, and package bodies have `VALID` status and that no compilation errors remain.

### Question 8: What naming convention will you use for procedures, functions, packages, cursors, exceptions, parameters and variables, and why does a convention matter?

The project will use consistent naming conventions:

| Object | Naming convention | Example |
|---|---|---|
| Procedure | `prc_` | `prc_add_crop_observation` |
| Function | `fn_` | `fn_get_country_name` |
| Package | `pkg_` | `pkg_agriyields` |
| Cursor | `cur_` | `cur_crop_statistics` |
| Exception | `ex_` | `ex_invalid_observation` |
| Parameter | `p_` | `p_item_code` |
| Local variable | `v_` | `v_numeric_value` |
| Constant | `c_` | `c_max_batch_size` |

Consistent naming makes code easier to read, maintain, test, and troubleshoot.

## 3. Planned PL/SQL Structure

The Phase V implementation will be organized as follows:

- **Procedures:** Three data-management procedures for inserting, updating, and deleting observations.
- **Functions:** Three reusable functions for country lookup, average calculation, and observation validation.
- **Package:** One package named `pkg_agriyields`, grouping related public procedures and functions while keeping helper logic private.
- **Explicit cursor:** A cursor-based process for processing agricultural observations in batches using `BULK COLLECT` or `FORALL`.
- **Window functions:** Five analytical queries answering the business questions described above.
- **Exception handling:** Every procedure and function will include appropriate exception handling.
- **Transactions:** Test scripts will demonstrate `COMMIT`, `ROLLBACK`, and `SAVEPOINT`.

## 4. Testing Strategy

Every procedure and function will be tested using:

1. Normal valid inputs.
2. Edge cases and boundary values.
3. Invalid inputs and expected Oracle errors.
4. Expected versus actual results.
5. Transaction failure and rollback verification.

Test scripts and recorded results will be stored in the project's `tests/` directory. Screenshots will provide evidence of execution and display the connected PDB name.

## 5. Phase V Deliverables

The implementation will follow this structure:

- `plsql/README.md`
- `plsql/procedures/`
- `plsql/functions/`
- `plsql/packages/`
- `plsql/analytics/`
- `tests/`
- `screenshots/`

Every SQL script will include the student's name, student ID, group, and project name in its header.

## 6. Conclusion

Phase V extends AgriYield from a structured agricultural database into a system with reusable PL/SQL business logic and analytical capabilities. The implementation will emphasize data integrity, maintainability, transaction safety, meaningful agricultural analysis, and comprehensive testing.
