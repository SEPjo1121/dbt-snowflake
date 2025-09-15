with source as (

    select *
    from SNOWFLAKE_SAMPLE_DATA.TPCH_SF10.ORDERS

),

renamed as (

    select
        o_orderkey       as order_id,
        o_custkey        as customer_id,
        o_orderstatus    as order_status,
        o_totalprice     as order_total,
        cast(o_orderdate as date) as order_date,
        o_orderpriority  as order_priority,
        o_clerk          as clerk
    from source

)

select * from renamed
