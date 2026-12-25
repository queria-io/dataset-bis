-- 国の集まりに国コードが入っていない。BIS が新しい集まりを足したら、名前で気づけるようにする
select distinct 'policy_rates' as table_name, area_code, area_name from {{ ref('policy_rates') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'us_dollar_exchange_rates' as table_name, area_code, area_name from {{ ref('us_dollar_exchange_rates') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'effective_exchange_rates' as table_name, area_code, area_name from {{ ref('effective_exchange_rates') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'residential_property_prices' as table_name, area_code, area_name from {{ ref('residential_property_prices') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'consumer_prices' as table_name, area_code, area_name from {{ ref('consumer_prices') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'total_credit' as table_name, area_code, area_name from {{ ref('total_credit') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'credit_to_gdp_gaps' as table_name, area_code, area_name from {{ ref('credit_to_gdp_gaps') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
union all
select distinct 'debt_service_ratios' as table_name, area_code, area_name from {{ ref('debt_service_ratios') }} where iso2_code is not null and regexp_matches(lower(area_name), 'econom|countries|world|euro area|total|aggregate')
