# project-1-sales-kpi-dashboard
this is my first work in the bath of data analysis the data was chosen by gemini if anyone sees this please make as much commentes and sugstins to improve as you can
# Automated Sales & Executive KPI Dashboard

## Business Problem
Executive teams need clear visibility into top-line revenue, regional margin leakage, and return rates to identify unprofitable segments and optimize discounting.

## Tech Stack
- **SQL Server (SSMS):** Multi-table joins (`INNER JOIN`, `LEFT JOIN`), `COALESCE`, and window functions (`ROW_NUMBER()`)
- **Excel & Power Query:** Data cleaning, deduplication, type standardization, and dynamic lookups
- **Power BI Desktop:** Star-schema data modeling, `DimDate` calendar table, and DAX KPI measures

## Repository Structure
- `sql/` — SQL exploration, joins, and ranking scripts (`day4_joins_and_ranking.sql`)
- `data/` — Cleaned staging files and schema documentation
- `powerbi/` — Power BI data model and dashboard file (`Day5_Project1_Model.pbix`)
- `images/` — Dashboard screenshots and previews *(coming in Week 3)*

## Status
- [x] Week 1: Data cleaning, SQL joins/ranking, star-schema model & initial DAX measures
- [ ] Week 2: Staging documentation & workspace setup
- [ ] Week 3: Interactive dashboard UI & executive insights
