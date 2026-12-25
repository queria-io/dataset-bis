-- 配布元の更新が止まったら気づけるようにする
{{ config(severity='warn') }}
select 'policy_rates' as table_name, max(period_start) as latest from {{ ref('policy_rates') }} having max(period_start) < current_date - 45
union all
select 'us_dollar_exchange_rates' as table_name, max(period_start) as latest from {{ ref('us_dollar_exchange_rates') }} having max(period_start) < current_date - 45
union all
select 'effective_exchange_rates' as table_name, max(period_start) as latest from {{ ref('effective_exchange_rates') }} having max(period_start) < current_date - 45
union all
select 'residential_property_prices' as table_name, max(period_start) as latest from {{ ref('residential_property_prices') }} having max(period_start) < current_date - 300
union all
select 'consumer_prices' as table_name, max(period_start) as latest from {{ ref('consumer_prices') }} having max(period_start) < current_date - 120
union all
select 'total_credit' as table_name, max(period_start) as latest from {{ ref('total_credit') }} having max(period_start) < current_date - 370
union all
select 'credit_to_gdp_gaps' as table_name, max(period_start) as latest from {{ ref('credit_to_gdp_gaps') }} having max(period_start) < current_date - 370
union all
select 'debt_service_ratios' as table_name, max(period_start) as latest from {{ ref('debt_service_ratios') }} having max(period_start) < current_date - 370
