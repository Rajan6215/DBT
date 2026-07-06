{{ config(
    materialized='view',
    tags=['staging','category']
) }}

with source_data as (

    select *
    from {{ source('raw','CATEGORY') }}

),

final as (

    select

        product_category_name,
        product_category_name_english

    from source_data

)

select *
from final