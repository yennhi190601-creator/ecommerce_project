with orders as (
    select * from {{ ref('fct_orders') }}
)

select
    date_trunc('month', purchased_at) as order_month,
    count(distinct order_id) as total_orders,
    count(distinct customer_unique_id) as total_active_customers,
    sum(total_order_value) as total_gross_value,
    sum(total_items_price) as total_item_revenue,
    sum(total_freight_value) as total_freight_cost,
    
    -- Calculated KPIs
    sum(total_order_value) / count(distinct order_id) as average_order_value,
    avg(delivery_time_days) as average_delivery_time_days,
    avg(delivery_delay_days) as average_delivery_delay_days,
    avg(avg_review_score) as average_review_score
from orders
where purchased_at is not null
group by 1
order by 1