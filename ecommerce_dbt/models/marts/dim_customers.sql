with customers as (
    select * from {{ ref('stg_customers') }}
),

geolocation as (
    select
        zip_code_prefix,
        avg(latitude) as latitude,
        avg(longitude) as longitude,
        max(city) as city,
        max(state) as state
    from {{ ref('stg_geolocation') }}
    group by 1
)

select
    c.customer_id,
    c.customer_unique_id,
    c.zip_code_prefix,
    coalesce(g.city, c.city) as city,
    coalesce(g.state, c.state) as state,
    g.latitude,
    g.longitude
from customers c
left join geolocation g
    on c.zip_code_prefix = g.zip_code_prefix