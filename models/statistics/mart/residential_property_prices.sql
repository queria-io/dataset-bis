select * from {{ ref('stg_residential_property_prices') }} order by area_code, price_type, measure, frequency, period_start
