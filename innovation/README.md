\# AgriYield – Power BI Innovation



\## 1. Overview



AgriYield uses Microsoft Power BI Desktop as its data visualization and agricultural decision-support tool. It connects directly to the Oracle database and presents agricultural production, harvested area, and crop yield information through an interactive dashboard.



\## 2. Technology Used



\- \*\*Visualization Tool:\*\* Microsoft Power BI Desktop

\- \*\*Database:\*\* Oracle Database 21c

\- \*\*Oracle Schema:\*\* JUSTIN\_ADMIN

\- \*\*Connected View:\*\* VW\_AGRI\_REPORTING

\- \*\*Connection Type:\*\* Oracle Database

\- \*\*Server:\*\* localhost:1522

\- \*\*Service/PDB:\*\* B\_29403\_JUSTIN\_AGRI\_DB



\## 3. Database Connection



Power BI connects to the AgriYield Oracle Pluggable Database using the Oracle Database connector.



The reporting view `VW\_AGRI\_REPORTING` provides the agricultural observations and descriptive information required by the dashboard.



Database credentials are configured locally and are not included in this repository.



\## 4. Dashboard Features



The dashboard includes three KPI cards:



\- Total Production (tonnes)

\- Total Harvested Area (ha)

\- Average Crop Yield (kg/ha)



It also includes:



\- Production trend by year (line chart).

\- Production by crop (bar chart).

\- Production by country (bar chart).

\- Country slicer.

\- Crop slicer.

\- Numeric year range slicer (2010–2024).



\## 5. Interactive Testing



The dashboard was tested using the Year, Country, and Crop slicers.



The tests confirmed that selecting different years, countries, and crops updates the dashboard visuals and KPI values.



The full dataset selection was restored after testing.



\## 6. How to Run



1\. Install Microsoft Power BI Desktop.

2\. Open `AgriYield\_Dashboard.pbix`.

3\. Connect to the Oracle database using the configured Oracle connection.

4\. Authenticate using the authorized database credentials.

5\. Refresh the data when necessary.

6\. Use the dashboard slicers to explore agricultural production, harvested area, and crop yield.



The Oracle database must be running and accessible for live data access.



\## 7. Project Files



| File | Description |

|---|---|

| `AgriYield\_Dashboard.pbix` | Interactive Power BI dashboard |

| `README.md` | Innovation documentation |

| `../screenshots/PowerBI\_Dashboard.png` | Dashboard evidence screenshot |



\## 8. Security



Database credentials and passwords must never be committed to GitHub.



Power BI uses the authorized Oracle database account to access the reporting data. Database-side business logic, validation, and security controls remain managed within Oracle.



\## 9. Future Improvements



\- Add more advanced agricultural performance indicators.

\- Introduce crop yield comparisons across regions.

\- Improve dashboard navigation and visual presentation.

\- Schedule data refreshes where the database environment permits.



