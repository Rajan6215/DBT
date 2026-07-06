{{ config(
    materialized='view'
) }}

with source_data as (

    select *
    from {{ source('raw','ORDER_REVIEW') }}

),

final as (

    select

        review_id,
        order_id,
        review_score,
        review_creation_date,
        review_answer_timestamp

    from source_data

)

select *
from final