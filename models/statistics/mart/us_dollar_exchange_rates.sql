select * from {{ ref('stg_us_dollar_exchange_rates') }} order by area_code, currency_code, frequency, collection, period_start
