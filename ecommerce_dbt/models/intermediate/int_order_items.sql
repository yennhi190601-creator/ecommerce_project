with items as (
    select * from {{ ref('stg_order_items') }}
)

select
    order_id,
    sum(price) as total_items_price,
    sum(freight_value) as total_freight_value,
    count(order_item_id) as total_items_count
from items
group by 1