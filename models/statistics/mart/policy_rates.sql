select * from {{ ref('stg_policy_rates') }} order by area_code, frequency, period_start
