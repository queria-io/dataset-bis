-- 知らないコードや読めない時期が届いたら、空のまま公開せずに止める。iso2_code は国の集まりで空になる
select 'policy_rates' as table_name, count(*) as n from {{ ref('policy_rates') }} where area_code is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'us_dollar_exchange_rates' as table_name, count(*) as n from {{ ref('us_dollar_exchange_rates') }} where area_code is null or currency_code is null or frequency is null or collection is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'effective_exchange_rates' as table_name, count(*) as n from {{ ref('effective_exchange_rates') }} where area_code is null or price_type is null or basket is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'residential_property_prices' as table_name, count(*) as n from {{ ref('residential_property_prices') }} where area_code is null or price_type is null or measure is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'consumer_prices' as table_name, count(*) as n from {{ ref('consumer_prices') }} where area_code is null or measure is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'total_credit' as table_name, count(*) as n from {{ ref('total_credit') }} where area_code is null or borrower is null or lender is null or valuation is null or measure is null or adjustment is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'credit_to_gdp_gaps' as table_name, count(*) as n from {{ ref('credit_to_gdp_gaps') }} where area_code is null or measure is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
union all
select 'debt_service_ratios' as table_name, count(*) as n from {{ ref('debt_service_ratios') }} where area_code is null or borrower is null or frequency is null or period_start is null or area_name is null or value is null having count(*) > 0
