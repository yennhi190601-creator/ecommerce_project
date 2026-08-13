with payments as (
    select * from {{ ref('stg_order_payments') }}
)

select
    order_id,
    sum(payment_value) as total_payment_value,
    max(payment_installments) as max_payment_installments,
    group_concat(distinct payment_type, ', ') as payment_methods
from payments
group by 1