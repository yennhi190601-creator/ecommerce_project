with order_items as (
    select * from {{ ref('stg_order_items') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

products as (
    select * from {{ ref('int_products_translated') }}
),

customers as (
    select * from {{ ref('stg_customers') }}
),

sellers as (
    select * from {{ ref('stg_sellers') }}
)

select
    -- Primary Key (composite)
    {{ dbt_utils.generate_surrogate_key(['oi.order_id', 'oi.order_item_id']) }} as order_item_key,
    
    oi.order_id,
    oi.order_item_id,
    oi.product_id,
    oi.seller_id,
    o.customer_id,
    c.customer_unique_id,
    
    -- Timestamps
    o.purchased_at,
    o.delivered_at,
    oi.shipping_limit_at,
    
    -- Dimensions
    p.category_name_en,
    c.state as customer_state,
    s.state as seller_state,
    
    -- Metrics
    oi.price,
    oi.freight_value
from order_items oi
left join orders o
    on oi.order_id = o.order_id
left join products p
    on oi.product_id = p.product_id
left join customers c
    on o.customer_id = c.customer_id
left join sellers s
    on oi.seller_id = s.seller_id