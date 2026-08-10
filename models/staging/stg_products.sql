SELECT
    $1::NUMBER AS product_id,
    TRIM($2::VARCHAR) AS product_name,
    TRIM($3::VARCHAR) AS category,
    $4::NUMBER(10,2) AS price
FROM {{ source('bronze', 'BRONZE_PRODUCTS') }}