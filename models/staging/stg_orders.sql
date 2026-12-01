select distinct
    id as order_id,
    cast(order_date as date) as order_date,
    cast(shipped_date as date) as shipped_date,
    cast(paid_date as date) as paid_date,
    status_id as order_status_id,
    'northwind' as source_system

from {{ source('raw', 'orders') }}