# Automated Sales & Executive KPI Dashboard

> This is my first project on my data analysis path! If you see anything that can be improved, please feel free to share comments and suggestions—I'd really appreciate the feedback.

## Business Problem
Executive teams need clear visibility into top-line revenue, regional margin leakage, and return rates to identify unprofitable segments and optimize discounting.

## Tech Stack
- **SQL Server (SSMS):** Multi-table joins (`INNER JOIN`, `LEFT JOIN`), `COALESCE`, CTEs, and window functions (`ROW_NUMBER()`, `DENSE_RANK()`)
- **Excel & Power Query:** Data cleaning, deduplication, type standardization, and dynamic lookups
- **Power BI Desktop:** Star-schema data modeling, `DimDate` calendar table, and DAX KPI measures

## Key Insights (So Far)
- **Overall Profitability:** Across the cleaned Excel sales dataset (`$146,851.09` revenue, `$13.42K` profit, `9.14%` margin), every Region and Sub-Category is net positive in aggregate.
- **Margin Leakage:** 39 negative-profit orders total `-$4,998.77` in losses across `$36,969.92` in sales, driven heavily by **30%–70% discounts** on Tables, Chairs, Phones, and Copiers.
- **Top Losing Orders:** `CA-2025-109120` (Tables/Central, `-$617.59` at `0.50` discount), `CA-2026-158991` (Tables/Central, `-$616.93` at `0.70` discount), and `CA-2025-154524` (Phones/East, `-$466.09` at `0.70` discount).
