with orders as (
    select * from {{ ref('stg_orders') }}
),

lineitems as (
    select * from {{ ref('stg_lineitem') }}
),

order_revenue as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        sum(l.extended_price * (1 - l.discount)) as net_revenue,
        sum(l.extended_price * (1 - l.discount) * (1 + l.tax)) as gross_revenue
    from orders o
    join lineitems l on o.order_id = l.order_id
    group by 1,2,3
)

select * from order_revenue
