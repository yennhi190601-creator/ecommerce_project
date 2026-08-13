with source as (
    select * from {{ source('raw', 'raw_orders') }}
),

renamed as (
    select
        order_id,
        customer_id,
        order_status,
        {{ cast_to_timestamp({
            'order_purchase_timestamp':'purchased_at', 
            'order_approved_at':'approved_at', 
            'order_delivered_carrier_date':'dispatched_at', 
            'order_delivered_customer_date':'delivered_at', 
            'order_estimated_delivery_date':'estimated_delivery_at'
        }) }}
    from source
)

select * from renamed


-- select
--     order_id,
--     customer_id,
--     order_status,
--     cast(order_purchase_timestamp as timestamp) as purchased_at,
--     cast(order_approved_at as timestamp) as approved_at,
--     cast(order_delivered_carrier_date as timestamp) as dispatched_at,
--     cast(order_delivered_customer_date as timestamp) as delivered_at,
--     cast(order_estimated_delivery_date as timestamp) as estimated_delivery_at
-- from source