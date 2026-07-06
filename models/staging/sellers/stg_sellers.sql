{{ config(
    materialized='view',
    tags=['staging','sellers']
) }}

with source_data as (

    select *
    from {{ source('raw','SELLERS') }}

),

final as (

    select

        seller_id,
        seller_zip_code_prefix,
        initcap(seller_city) as seller_city,
        upper(seller_state) as seller_state

    from source_data

)

select *
from final