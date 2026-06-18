with orders as (
    select * from {{ ref('stg_orders') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

items as (
    select * from {{ ref('int_order_items_aggregated') }}
),

payments as (
    select * from {{ ref('int_orders_payments_aggregated') }}
),

reviews as (
    select * from {{ ref('int_orders_reviews_aggregated') }}
)

select
    o.order_id,
    o.customer_id,
    c.customer_unique_id,
    o.order_status,
    o.purchased_at,
    o.approved_at,
    o.dispatched_at,
    o.delivered_at,
    o.estimated_delivery_at,
    
    -- Delivery timelines in days
    date_diff('day', o.purchased_at, o.delivered_at) as delivery_time_days,
    date_diff('day', o.purchased_at, o.estimated_delivery_at) as estimated_delivery_time_days,
    date_diff('day', o.estimated_delivery_at, o.delivered_at) as delivery_delay_days,
    
    -- Item metrics
    coalesce(i.total_items_price, 0.0) as total_items_price,
    coalesce(i.total_freight_value, 0.0) as total_freight_value,
    coalesce(i.total_items_price, 0.0) + coalesce(i.total_freight_value, 0.0) as total_order_value,
    coalesce(i.total_items_count, 0) as total_items_count,
    
    -- Payment metrics
    coalesce(p.total_payment_value, 0.0) as total_payment_value,
    coalesce(p.max_payment_installments, 0) as max_payment_installments,
    p.payment_methods,
    
    -- Review metrics
    r.avg_review_score,
    coalesce(r.total_reviews, 0) as total_reviews
from orders o
left join customers c
    on o.customer_id = c.customer_id
left join items i
    on o.order_id = i.order_id
left join payments p
    on o.order_id = p.order_id
left join reviews r
    on o.order_id = r.order_id