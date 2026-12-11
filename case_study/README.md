# Case Study — dbt Project
A dbt + Snowflake project built in ~8 hours as a time-boxed case study. The focus was on establishing a single source of truth for sales metrics and migrating business logic out of Power BI (DAX) into dbt, ensuring logic is centralized at the warehouse layer.

Note: This repository contains the dbt transformation code only. Raw source data is not included.

## Quick facts
- **Stack:** Snowflake, dbt Core.
- **Architecture:** staging → marts (dim_customers, fct_orders) → reporting (report_sales_revenue).
- **Quality:** Schema tests (unique, not_null, relationships) and custom singular tests.

## Models
| Layer | Purpose |
|-------|---------|
| staging | Clean, typed source models, 1:1 with correct grain |
| marts | Curated, business-facing models, dims and facts |
| reporting | Report-specific models on top of marts — e.g. month-grain revenue for Power BI|

## Key decisions
- **Revenue grain:** orders (order grain); Also month grain in report_sales_revenue because targets at month grain
- **Gross Revenue:** orders with status `Completed` or `Invoiced`.
- **Net Revenue:** Gross − Discount − Tax.
- **Customers:** one row per customer, latest segment retained
- **Targets:** latest target per region/month
- **Tests:** enforce that all models use the same definitions.

## Selected model lineage overview
![Selected model lineage overview](docs/selected_lineage.png)