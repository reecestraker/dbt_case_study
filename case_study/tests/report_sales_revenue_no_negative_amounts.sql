select *
from {{ ref('report_sales_revenue') }}
where gross_amount_eur < 0
   or net_amount_eur < 0
