# AgriYield: Crop Yield Analysis and Agricultural Decision Support System

## Student Information

| Item | Details |
|---|---|
| Student | Justin Micomyiza |
| Student ID | 29403 |
| Group | B |
| Course | INSY 8311 – Database Development with PL/SQL |
| Academic Year | 2026–2027 |
| Project Domain | Agriculture |
| Database | Oracle Database 21c |
| Programming Language | SQL and PL/SQL |
| Innovation Tool | Microsoft Power BI |

## 1. Project Overview

AgriYield is an agricultural data analysis and decision-support system designed to organize, validate, store, and analyze crop production statistics. It uses FAOSTAT data in an Oracle relational database and applies SQL and PL/SQL business logic to support agricultural reporting and analysis.

The project also includes an interactive Power BI dashboard connected to the Oracle database to present crop production, harvested area, and yield indicators.

## 2. Problem Statement

Agricultural decision-makers need reliable information to understand crop production trends, compare agricultural performance, and identify variations in crop yields across countries and years.

AgriYield addresses this need by providing a structured database, validated agricultural observations, reusable PL/SQL operations, analytical queries, database security controls, auditing, and visual reporting.

## 3. Project Objectives

- Store agricultural production statistics in an Oracle database.
- Analyze crop production, harvested area, and yield.
- Compare agricultural performance across countries, crops, and years.
- Apply database constraints and validation rules to maintain data integrity.
- Develop reusable PL/SQL procedures, functions, packages, and triggers.
- Implement security controls and database auditing.
- Present agricultural indicators through an interactive Power BI dashboard.

## 4. Data Source and Dataset

**Source:** Food and Agriculture Organization Corporate Statistical Database (FAOSTAT).

- [FAOSTAT website](https://www.fao.org/faostat/)
- [FAOSTAT Crops and Livestock Products](https://www.fao.org/faostat/en/#data/QCL)

**Dataset file:** `FAOSTAT_data_en_11-18-2026.csv`

| Dataset characteristic | Verified value |
|---|---:|
| Data records | 4,041 |
| Source columns | 15 |
| Countries or areas | 18 |
| Crops | 6 |
| Agricultural elements | 3 |
| Years | 15 (2010–2024) |
| Data-quality flags | 5 |
| File size | 615,970 bytes (approximately 601.5 KiB) |

**Crops analyzed:** Bananas, Beans (dry), Cassava (fresh), Maize (corn), Rice, and Sorghum.

**Agricultural elements:** Area harvested (ha), Production (t), and Yield (kg/ha).

**Verified data-quality flag counts:**

| Flag | Records |
|---|---:|
| A | 2,328 |
| E | 825 |
| I | 562 |
| X | 290 |
| M | 36 |
| **Total** | **4,041** |

The 36 missing numeric observations were retained rather than incorrectly converted to zero or discarded.

**Data limitation:** The project analyzes available country-level agricultural statistics. It does not claim to represent individual farm-level production or establish causal relationships.

## 5. Database Design

The relational database contains six principal tables:

| Table | Purpose |
|---|---|
| `COUNTRIES` | Stores country and area information |
| `CROPS` | Stores crop reference information |
| `AGRICULTURAL_ELEMENTS` | Defines agricultural measurement elements and units |
| `AGRICULTURAL_YEARS` | Stores agricultural reporting years |
| `DATA_QUALITY_FLAGS` | Stores FAOSTAT data-quality flags |
| `CROP_STATISTICS` | Stores agricultural observations |

The five reference tables are related to the central `CROP_STATISTICS` table through foreign-key relationships.

The database design uses primary keys, foreign keys, unique constraints, check constraints, and appropriate normalization to support data integrity.

**Design documentation:**
- [Data Dictionary](docs/design/data_dictionary.md)
- [Normalization Documentation](docs/design/normalization.md)
- [Entity Relationship Diagram](docs/design/erd.png)
- [Original ERD](docs/design/AgriYield_PhaseIV_ERD.drawio)

## 6. Project Implementation

### Phase I – Business Process Modeling

**Status: Completed**

This phase modeled the agricultural data workflow, from collecting FAOSTAT statistics through validation, database storage, analysis, and reporting.

**Modeling tool:** diagrams.net (draw.io).

Deliverables:
- [Business Process Diagram (PDF)](docs/business_process/AgriYield_Business_Process_29403.drawio.pdf)
- [Full Business Process Explanation](docs/business_process/business_process_explanation.pdf)
- [One-Page Business Process Explanation](docs/business_process/business_process_one_page_explanation.pdf)

### Phase II – Data Understanding and Database Design

**Status: Completed**

This phase involved understanding the FAOSTAT dataset, inspecting data quality, identifying entities and relationships, and preparing the logical database design.

Deliverables:
- [Dataset Card](data/dataset_card.md)
- [Raw Dataset](data/raw/FAOSTAT_data_en_11-18-2026.csv)
- [Normalization Documentation](docs/design/normalization.md)
- [Data Dictionary](docs/design/data_dictionary.md)
- [ERD](docs/design/erd.png)

### Phase III – Oracle Database and PDB Creation

**Status: Completed**

The Oracle 21c environment and AgriYield Pluggable Database were configured.

| Configuration | Value |
|---|---|
| PDB | `B_29403_JUSTIN_AGRI_DB` |
| Administrator | `JUSTIN_ADMIN` |
| Data tablespace | `AGRIYIELD_DATA` |
| Index tablespace | `AGRIYIELD_IDX` |
| Temporary tablespace | `AGRIYIELD_TEMP` |
| Archive logging | Enabled |
| Enterprise Manager Express | HTTPS port `5503` |

Deliverables:
- [Database Setup Scripts](database/setup/)
- [Database Configuration Evidence](database/screenshots/)

### Phase IV – Table Creation, Data Loading and Validation

**Status: Completed**

Six relational tables were created, and the FAOSTAT dataset was staged, cleaned, validated, and loaded into the final database tables.

Implementation included:
- Primary-key, foreign-key, unique, NOT NULL, and CHECK constraints.
- Foreign-key delete behavior testing: CASCADE, SET NULL, and NO ACTION.
- Seven indexes, including the composite index `IDX_CS_CROP_YEAR`.
- Three views: `VW_AGRI_REPORTING`, `VW_CROP_YEAR_SUMMARY`, and `VW_AGRI_READONLY`.
- Raw and cleaned staging tables.
- Data-type conversion, duplicate inspection, missing-value inspection, and year validation.

**Verified database row counts:**

| Table | Records |
|---|---:|
| COUNTRIES | 18 |
| CROPS | 6 |
| AGRICULTURAL_ELEMENTS | 3 |
| AGRICULTURAL_YEARS | 15 |
| DATA_QUALITY_FLAGS | 5 |
| CROP_STATISTICS | 4,041 |

The tested composite-index execution plan had an estimated optimizer cost of 1, compared with 7 for the full table scan. These are optimizer cost estimates, not measured execution times.

Deliverables:
- [Database DDL](database/ddl/)
- [Database DML](database/dml/)
- [Database Tests](database/tests/)
- [SQL Analysis Queries](queries/)
- [Database Screenshots](database/screenshots/)

### Phase V – PL/SQL Development, Analytics and Testing

**Status: Completed**

This phase implemented reusable PL/SQL business logic for managing and analyzing agricultural observations.

Implemented components include:
- `PKG_AGRIYIELDS` package and package body.
- `FN_GET_COUNTRY_NAME`.
- `FN_GET_CROP_YEAR_AVERAGE`.
- `FN_VALIDATE_OBSERVATION`.
- `PRC_ADD_CROP_OBSERVATION`.
- `PRC_BULK_CROP_SUMMARY`.
- `PRC_DELETE_CROP_OBSERVATIONS`.
- `PRC_UPDATE_CROP_OBSERVATION`.

Additional implementation:
- Explicit cursor processing and BULK COLLECT.
- Exception handling and custom application errors.
- Transaction management and rollback testing.
- Analytical SQL queries using Oracle window functions.
- Functional tests for adding, updating, deleting, validating, and summarizing observations.

All nine standalone and packaged PL/SQL objects were verified as VALID.

Deliverables:
- [PL/SQL Documentation](plsql/README.md)
- [PL/SQL Scripts](plsql/)
- [SQL Analysis Queries](queries/)

### Phase VI – Triggers, Security and Auditing

**Status: Completed**

This phase focused on protecting database operations, enforcing access restrictions, and recording relevant database activity.

Implementation and testing covered:
- Database trigger implementation and testing.
- User access and privilege restrictions.
- Denied unauthorized table-creation attempts.
- Employee access control testing.
- SQL injection test scenarios.
- Audit logging and verification of recorded activity.
- Restricted access to audit information.
- Transaction and database security behavior.

Evidence is available in the project screenshots:

- `Phase6_Create_Table_Denied.png`
- `Phase6_Employee_Access.png`
- `Phase6_SQL_Injection_Test.png`
- `Phase6_Audit_Log.png`
- `Phase6_Audit_Access_Denied.png`

See the [`screenshots/`](screenshots/) directory for the evidence.

### Phase VII – Documentation, Innovation and Final Presentation

**Status: Completed**

This phase consolidated the project documentation, developed the Power BI innovation, prepared the end-to-end data pipeline diagram, and produced the final project presentation.

#### Power BI Innovation

The project includes an Oracle-connected Microsoft Power BI dashboard using the `VW_AGRI_REPORTING` database view.

**Database connection:**
- Database: Oracle Database 21c
- Server: `localhost:1522/B_29403_JUSTIN_AGRI_DB`
- Schema: `JUSTIN_ADMIN`
- Reporting view: `VW_AGRI_REPORTING`

**Dashboard features:**
- Total Production (tonnes) KPI.
- Total Harvested Area (ha) KPI.
- Average Crop Yield (kg/ha) KPI.
- Production trends by year.
- Crop performance comparisons.
- Country comparisons.
- Interactive year, country, and crop slicers.

The dashboard provides a visual interface for exploring agricultural performance across the selected countries, crops, and reporting years.

**Power BI deliverables:**
- [Power BI Dashboard File](innovation/AgriYield_Dashboard.pbix)
- [Innovation Documentation](innovation/README.md)
- [Dashboard Screenshot](screenshots/PowerBI_Dashboard.png)

#### End-to-End Data Pipeline

The pipeline diagram illustrates the complete flow from FAOSTAT data collection to agricultural analysis and decision support.

Its stages include:
1. Data source.
2. Data understanding and database design.
3. Oracle database.
4. Data cleaning and loading.
5. PL/SQL business logic.
6. Security, rules, and auditing.
7. Power BI innovation.
8. Results and end users.

Deliverables:
- [Pipeline Diagram (PNG)](docs/pipeline/data_pipeline.png)
- [Editable Pipeline Diagram (draw.io)](docs/pipeline/AgriYield_Data_Pipeline.drawio)

#### Final Presentation

The final project presentation summarizes the problem, objectives, database design, implementation phases, PL/SQL functionality, security, innovation, results, and future improvements.

- [Download Final Project Presentation](docs/presentation/GrpB_29403_Justin_AgriYield_presentation.pptx)

## 7. Project Status Summary

| Phase | Description | Status |
|---|---|---|
| I | Business Process Modeling | Completed |
| II | Data Understanding and Database Design | Completed |
| III | Oracle PDB Creation and Configuration | Completed |
| IV | Table Creation, Data Loading and Validation | Completed |
| V | PL/SQL Development, Analytics and Testing | Completed |
| VI | Triggers, Security and Auditing | Completed |
| VII | Documentation, Innovation and Final Presentation | Completed |

**Overall project status: All seven implementation phases completed.**

## 8. Repository Structure

```text
AgriYield/
├── data/
│   ├── raw/
│   └── dataset_card.md
├── database/
│   ├── setup/
│   ├── ddl/
│   ├── dml/
│   ├── tests/
│   └── screenshots/
├── docs/
│   ├── business_process/
│   ├── design/
│   ├── research/
│   ├── proposal/
│   ├── pipeline/
│   └── presentation/
├── innovation/
│   ├── AgriYield_Dashboard.pbix
│   └── README.md
├── plsql/
├── queries/
├── screenshots/
└── README.md
```

## 9. How to Access the Project

1. Clone or download this repository.
2. Configure Oracle Database 21c and the AgriYield PDB.
3. Run the database setup, DDL, staging, loading, and validation scripts in the appropriate order.
4. Review the PL/SQL scripts and execute the relevant tests.
5. Open `innovation/AgriYield_Dashboard.pbix` using Microsoft Power BI Desktop.
6. Configure the Oracle connection using an authorized database account and the appropriate Oracle client/provider.
7. Review the dashboard and project documentation.

**Important:** The Power BI report uses an Oracle database connection. The connection settings and data-refresh behavior depend on the local Power BI and Oracle environment. Database credentials should be configured locally and must not be committed to the repository.

## 10. Limitations and Future Improvements

Potential future improvements include:
- Expanding the dataset to include additional countries, crops, and reporting years.
- Incorporating more detailed regional and farm-level agricultural information where available.
- Adding predictive analytics for crop yield estimation.
- Developing additional agricultural performance indicators.
- Improving automated data-refresh and reporting workflows.
- Extending the dashboard with additional analytical views.

## 11. Conclusion

AgriYield delivers a structured agricultural data analysis and decision-support system built with Oracle Database 21c, SQL, PL/SQL, and Microsoft Power BI.

The project progressed through seven implementation phases, covering business process modeling, data understanding, database design, database configuration, data loading and validation, PL/SQL business logic, security and auditing, and the final visualization and documentation.

The resulting system contains 4,041 agricultural observations covering 18 countries or areas, six crops, three agricultural measurement elements, and 15 years from 2010 to 2024.

By combining relational database design, reusable PL/SQL operations, data validation, security controls, auditing, and interactive reporting, AgriYield provides a foundation for exploring agricultural production and crop-yield trends.

## 12. References

- [FAOSTAT – Food and Agriculture Organization](https://www.fao.org/faostat/)
- [FAOSTAT Crops and Livestock Products](https://www.fao.org/faostat/en/#data/QCL)
- [Oracle Database Documentation](https://docs.oracle.com/en/database/)
- [Microsoft Power BI Documentation](https://learn.microsoft.com/en-us/power-bi/)
- [diagrams.net Documentation](https://www.diagrams.net/)
