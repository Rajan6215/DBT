SELECT
    $1::NUMBER AS order_id,
    $2::NUMBER AS customer_id,
    $3::DATE AS order_date,
    TRIM($4::VARCHAR) AS status
FROM {{ source('bronze', 'BRONZE_ORDERS') }}