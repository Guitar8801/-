select distinct
    id               as product_id,            
    product_name,                          
    supplier_ids,
    discontinued
from {{source('raw', 'products')}} 