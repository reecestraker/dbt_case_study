select f.customer_id
from {{ ref('fct_orders') }} f
left join {{ ref('dim_customers') }} d
  on f.customer_id = d.customer_id
where d.customer_id is null
