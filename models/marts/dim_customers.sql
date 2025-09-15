with customers as (

    select *
    from SNOWFLAKE_SAMPLE_DATA.TPCH_SF10.CUSTOMER

)

select
    c_custkey    as customer_id,
    c_name       as customer_name,
    c_nationkey  as nation_id,
    c_acctbal    as account_balance
from customers
