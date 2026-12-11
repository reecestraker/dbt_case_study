select
    country_code,
    revenue_month,
    order_status,
    order_type,
    sales_channel,
    is_revenue,
    count(*) as row_count
from {{ ref('report_sales_revenue') }}
group by 1,2,3,4,5,6
having count(*) > 1
