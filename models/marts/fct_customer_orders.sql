with customers as (
    select * from {{ref('stg_customers')}}
),

orders as (
    select * from {{ref('stg_orders')}}
),

final as (
    select c.customer_id,
    c.full_name,
    count(o.order_id) as orders_count,
    sum(o.amount) as lifetime_value,
    min(o.order_date) as first_order_date
    from customers c
    left join orders o
    ON c.customer_id = o.customer_id
    group by 1,2
)

select * from final