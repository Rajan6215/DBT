{{ config(
    materialized='view',
    tags=['staging','payments']
) }}

with source_data as (

    select *
    from {{ source('raw','ORDER_PAYMENT') }}

),

final as (

    select

        order_id,
        payment_sequential,
        payment_type,
        payment_installments,
        payment_value

    from source_data

)

select *
from final