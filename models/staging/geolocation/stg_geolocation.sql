{{ config(
    materialized='view',
    tags=['staging','geolocation']
) }}

with source_data as (

    select *
    from {{ source('raw','GEOLOCATION') }}

),

final as (

    select

        geolocation_zip_code_prefix,
        geolocation_lat,
        geolocation_lng,
        initcap(geolocation_city) as geolocation_city,
        upper(geolocation_state) as geolocation_state

    from source_data

)

select *
from final