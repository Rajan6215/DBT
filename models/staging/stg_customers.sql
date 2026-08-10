SELECT
    $1::NUMBER AS customer_id,
    TRIM($2::VARCHAR) AS customer_name,
    LOWER(TRIM($3::VARCHAR)) AS email,
    TRIM($4::VARCHAR) AS city,
    TRIM($5::VARCHAR) AS state,
    $6::DATE AS signup_date
FROM {{ source('bronze', 'BRONZE_CUSTOMERS') }}