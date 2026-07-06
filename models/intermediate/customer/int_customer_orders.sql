{{ config(
    materialized='view',
    tags=['intermediate','customer']
) }}

with customers as (

    select *
    from {{ ref('stg_customer') }}

),

orders as (

    select *
    from {{ ref('stg_orders') }}

),

customer_orders as (

    select

        c.customer_id,

        c.customer_unique_id,

        c.customer_city,

        c.customer_state,

        count(o.order_id) as total_orders,

        min(o.order_purchase_timestamp) as first_order_date,

        max(o.order_purchase_timestamp) as latest_order_date

    from customers c

    left join orders o
        on c.customer_id = o.customer_id

    group by

        c.customer_id,
        c.customer_unique_id,
        c.customer_city,
        c.customer_state

)

select *
from customer_orders