select * from {{ ref('stg_total_credit') }} order by area_code, borrower, lender, valuation, measure, adjustment, frequency, period_start
