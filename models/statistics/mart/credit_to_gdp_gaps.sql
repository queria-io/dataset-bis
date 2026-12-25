select * from {{ ref('stg_credit_to_gdp_gaps') }} order by area_code, measure, frequency, period_start
