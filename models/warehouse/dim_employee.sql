select
    row_number() over (order by employee_id) as employee_key,
    employee_id,
    first_name,
    job_title
from {{ ref('stg_employees') }}