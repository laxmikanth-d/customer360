with source as (
    select * from {{ source('seeds','raw_customers') }}
),

renamed as (
    select
        id as customer_id,
        first_name,
        last_name,
        --- This is the cleaning logic we "hide"
        first_name || ' ' || last_name as full_name,
        email
    from source
)

select * from renamed