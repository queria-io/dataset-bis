select * from {{ ref('stg_consumer_prices') }} order by area_code, measure, frequency, period_start
