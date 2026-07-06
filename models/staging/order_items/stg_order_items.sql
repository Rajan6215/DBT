{{ config(
    materialized='view',
    tags=['staging','order_items']
) }}

with source_data as (

    select *
    from {{ source('raw','ORDER_ITEM') }}

),

final as (

    select

        order_id,
        order_item_id,
        product_id,
        seller_id,

        cast(shipping_limit_date as timestamp) as shipping_limit_date,

        price,
        freight_value

    from source_data

)

select *
from final