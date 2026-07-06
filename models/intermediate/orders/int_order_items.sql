{{ config(
    materialized='view',
    tags=['intermediate','orders']
) }}

with order_items as (

    select *
    from {{ ref('stg_order_items') }}

),

products as (

    select *
    from {{ ref('stg_products') }}

),

sellers as (

    select *
    from {{ ref('stg_sellers') }}

),

final as (

    select

        oi.order_id,

        oi.order_item_id,

        oi.product_id,

        p.product_category_name,

        oi.seller_id,

        s.seller_state,

        oi.price,

        oi.freight_value,

        oi.price + oi.freight_value as total_amount

    from order_items oi

    left join products p
        on oi.product_id = p.product_id

    left join sellers s
        on oi.seller_id = s.seller_id

)

select *
from final