select distinct
    'legacy'                                    as source_system,
    id                                          as order_id,
    employee_id,
    customer_id,
    cast(order_date   as date)                  as order_date,
    cast(shipped_date as date)                  as shipped_date,
    shipper_id,
    shipping_fee,
    payment_type,
    cast(paid_date    as date)                  as paid_date,
    status_id                                   as order_status_id
from {{ source('raw', 'legacy_orders') }}
