with sellers as (
    select * from {{ ref('stg_sellers') }}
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
    s.seller_id,
    s.zip_code_prefix,
    coalesce(g.city, s.city) as city,
    coalesce(g.state, s.state) as state,
    g.latitude,
    g.longitude
from sellers s
left join geolocation g
    on s.zip_code_prefix = g.zip_code_prefix