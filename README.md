# Denver Crime Data Cleaning, Spatial Validation & BI Reporting

End-to-end data cleaning, geospatial boundary validation, feature engineering, SQL ranking, and Power BI reporting for Denver crime incident and offense-code records. Developed as part of a collaborative team project, this repository contains my Python data-cleaning/feature pipeline, SQL district trend queries, and 3-page Power BI reporting deliverables.

## Key Findings & Analytical Highlights
* **Geospatial & District Data Hygiene:** Validated incident coordinates (`geo_lon`, `geo_lat`) against Denver's city boundary (`denvershape.geojson`), nullified out-of-bounds coordinates, trimmed string whitespace, checked duplicate records, and isolated unassigned/missing district codes (`district_id == 'U'` or `NaN`).
* **Homicide Patterns (Page 1):** Across 411 district-assigned homicides (2018–2023), activity peaks late at night between 8:00 PM and 1:00 AM (~8% per hour) and is highest in Police District 2 (22.6% of cases), while District 7 (Denver International Airport) accounts for 0.2%.
* **Citywide Offense Distribution (Page 2):** Across 386.34K recorded offenses, property and vehicle-related crimes lead the mix—led by Theft from Motor Vehicle (16.7%), Public Disorder (14.7%), Larceny (14.5%), and Auto Theft (14.5%)—with Districts 3 and 6 accounting for ~45% of total incidents.
* **Holiday vs. Regular-Day Crime Rates (Page 3):** Compared average daily crime counts on U.S. federal holidays plus Halloween against the regular-day baseline (184 crimes/day), showing peaks on New Year's Day (245), Juneteenth (213), Independence Day (206), and Labor Day (186), versus sharp drops on Thanksgiving (136) and Christmas Day (124).

## Repository Structure & Deliverables
* **Python Cleaning & Spatial Validation:** Loads raw crime and offense lookup tables, strips string whitespace, audits duplicates and unassigned districts, filters coordinates inside `denvershape.geojson`, and generates exploratory trend plots.
* **Holiday Feature Engineering (`add_holiday_features`):** Parses `first_occurrence_dt` to flag U.S. federal holidays (`observed=False`) and Halloween for holiday vs. regular-day comparisons.
* **SQL District & Quarterly Ranking:** Uses CTEs and window functions (`RANK()`) to rank the top 3 offense categories per police district and quarter alongside percentage share of district crime.
* **Power BI Report (`.pbix` / `.pbit` & PDF Export):**
  1. **Homicides Overview:** Hourly distribution, police district breakdown, subtype breakdown, headline KPI (`411`), and `2018`–`2023` Year slicer.
  2. **All Offenses Overview:** Hourly distribution, police district comparison, category share ranking, headline KPI (`386.34K`), and `2018`–`2023` Year slicer.
  3. **Holidays vs. Regular Days:** Average daily crimes across major holidays benchmarked against the regular-day baseline (`184`).

## Project Scope & Collaboration Note
* **Team Split:** This was a collaborative project. This repository strictly includes my Python cleaning/spatial/holiday code, SQL queries, and Power BI report/PDF export (raw source CSVs/GeoJSON and partner Tableau files are excluded).
* **Source Data:** Denver open crime incident dataset (`crime.csv`), offense code lookup (`offense_codes.csv`), and Denver municipal boundary (`denvershape.geojson`).
