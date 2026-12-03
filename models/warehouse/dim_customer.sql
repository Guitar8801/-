select
    row_number() over (order by customer_id) as customer_key,
    customer_id,
    company,
    city
from {{ ref('stg_customer') }}