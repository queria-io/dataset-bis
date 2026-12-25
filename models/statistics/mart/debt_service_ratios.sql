select * from {{ ref('stg_debt_service_ratios') }} order by area_code, borrower, frequency, period_start
