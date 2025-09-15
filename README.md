# dbt_tpch_demo

This is a demo dbt project using the `SNOWFLAKE_SAMPLE_DATA.TPCH_SF10` dataset.

## Models
- **stg_orders**: cleans and renames raw ORDERS data
- **stg_lineitem**: cleans and renames raw LINEITEM data
- **fct_order_revenue**: aggregates revenue per order
- **dim_customers**: basic customer dimension table

## How to run
```bash
dbt run
dbt test
```

## Notes
- All models are materialized as views (staging) or tables (marts).
- Example tests are included in `schema.yml`.
