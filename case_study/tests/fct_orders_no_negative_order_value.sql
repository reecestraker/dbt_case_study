select *
from {{ ref('fct_orders') }}
where net_amount_eur < 0
