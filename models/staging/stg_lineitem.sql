with source as (

    select *
    from SNOWFLAKE_SAMPLE_DATA.TPCH_SF10.LINEITEM

),

renamed as (

    select
        l_orderkey       as order_id,
        l_partkey        as part_id,
        l_suppkey        as supplier_id,
        l_quantity       as quantity,
        l_extendedprice  as extended_price,
        l_discount       as discount,
        l_tax            as tax,
        cast(l_shipdate as date) as ship_date
    from source

)

select * from renamed
