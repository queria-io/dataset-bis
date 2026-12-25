select * from {{ ref('stg_effective_exchange_rates') }} order by area_code, price_type, basket, frequency, period_start
