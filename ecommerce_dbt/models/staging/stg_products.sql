with source as (
    select * from {{ source('raw', 'raw_products') }}
)

select
    product_id,
    product_category_name as category_name_pt,
    cast(product_name_lenght as integer) as name_length,
    cast(product_description_lenght as integer) as description_length,
    cast(product_photos_qty as integer) as photos_qty,
    cast(product_weight_g as double) as weight_g,
    cast(product_length_cm as double) as length_cm,
    cast(product_height_cm as double) as height_cm,
    cast(product_width_cm as double) as width_cm
from source
