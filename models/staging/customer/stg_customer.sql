{{ config(
    materialized='view',
    tags=['staging','customer']
) }}

with source_data as (

    select *
    from {{ source('raw','CUSTOMER') }}

),

final as (

    select

        customer_id,
        customer_unique_id,
        customer_zip_code_prefix,
        initcap(customer_city) as customer_city,
        upper(customer_state) as customer_state

    from source_data

)

select *
from final