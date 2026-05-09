with source as (
    SELECT * FROM {{ source('seeds','raw_orders') }}
),

renamed as (
    SELECT 
        id AS order_id,
        customer_id,
        order_date,
        -- Standardizing status to uppercase
        upper(status) as status,
        amount
    FROM source
)

SELECT * FROM renamed