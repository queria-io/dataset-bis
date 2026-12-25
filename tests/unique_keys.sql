-- 1 行が 1 つの組み合わせ
select 'policy_rates' as table_name, count(*) as n from {{ ref('policy_rates') }} group by area_code, frequency, period_start having count(*) > 1
union all
select 'us_dollar_exchange_rates' as table_name, count(*) as n from {{ ref('us_dollar_exchange_rates') }} group by area_code, currency_code, frequency, collection, period_start having count(*) > 1
union all
select 'effective_exchange_rates' as table_name, count(*) as n from {{ ref('effective_exchange_rates') }} group by area_code, price_type, basket, frequency, period_start having count(*) > 1
union all
select 'residential_property_prices' as table_name, count(*) as n from {{ ref('residential_property_prices') }} group by area_code, price_type, measure, frequency, period_start having count(*) > 1
union all
select 'consumer_prices' as table_name, count(*) as n from {{ ref('consumer_prices') }} group by area_code, measure, frequency, period_start having count(*) > 1
union all
select 'total_credit' as table_name, count(*) as n from {{ ref('total_credit') }} group by area_code, borrower, lender, valuation, measure, adjustment, frequency, period_start having count(*) > 1
union all
select 'credit_to_gdp_gaps' as table_name, count(*) as n from {{ ref('credit_to_gdp_gaps') }} group by area_code, measure, frequency, period_start having count(*) > 1
union all
select 'debt_service_ratios' as table_name, count(*) as n from {{ ref('debt_service_ratios') }} group by area_code, borrower, frequency, period_start having count(*) > 1
union all
select 'policy_rate_definitions' as table_name, count(*) as n from {{ ref('policy_rate_definitions') }} group by area_code having count(*) > 1
