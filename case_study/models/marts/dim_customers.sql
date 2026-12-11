with cte_customers as
(
    select 
        *
    from 
        {{ ref('stg_customers') }}
)
select
    customer_id,
    customer_name,
    country_code,
    customer_segment,
    primary_sales_rep_id,
    onboarding_date,
    valid_from,
    --valid_to, --always null on active accounts.
    md_change_reason,
    credit_limit_eur
from
    cte_customers
where
    is_internal_test_account = 0    --remove test accounts here. Chosen to do here instead of staging.