{{ config(
    materialized='view',
    tags=['intermediate','payments']
) }}

with payments as (

    select *
    from {{ ref('stg_order_payments') }}

),

final as (

    select

        order_id,

        sum(payment_value) as total_payment,

        max(payment_installments) as max_installments,

        count(*) as payment_count

    from payments

    group by order_id

)

select *
from final