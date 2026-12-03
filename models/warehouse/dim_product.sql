with split_suppliers as (
    select
        p.product_id,
        p.product_name,
        try_cast(trim(unnest(string_split(p.supplier_ids, ';'))) as bigint) as supplier_id
    from {{ ref('stg_products') }} p
),
joined_suppliers as (
    select
        ss.product_id,
        ss.product_name,
        s.supplier_company
    from split_suppliers ss
    left join {{ ref('stg_suppliers') }} s
        on ss.supplier_id = s.supplier_id
),
deduped_products as (
    select
        product_id,
        any_value(product_name) as product_name,
        coalesce(
            string_agg(distinct supplier_company, ', ' order by supplier_company),
            'N/A'
        ) as supplier_company
    from joined_suppliers
    group by product_id
)
select
    row_number() over (order by product_id) as product_key,
    product_id,
    product_name,
    supplier_company
from deduped_products
