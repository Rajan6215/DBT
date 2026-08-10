SELECT
    $1::NUMBER AS order_item_id,
    $2::NUMBER AS order_id,
    $3::NUMBER AS product_id,
    $4::NUMBER AS quantity,
    $5::NUMBER(10,2) AS price
FROM {{ source('bronze', 'BRONZE_ORDER_ITEMS') }}