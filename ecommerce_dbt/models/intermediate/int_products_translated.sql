with products as (
    select * from {{ ref('stg_products') }}
),

translations as (
    select * from {{ ref('stg_category_translation') }}
)

select
    p.product_id,
    p.category_name_pt,
    coalesce(t.category_name_en, replace(p.category_name_pt, '_', ' ')) as category_name_en,
    p.name_length,
    p.description_length,
    p.photos_qty,
    p.weight_g,
    p.length_cm,
    p.height_cm,
    p.width_cm
from products p
left join translations t
    on p.category_name_pt = t.category_name_pt