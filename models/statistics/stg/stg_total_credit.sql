select
    {{ area("BORROWERS_CTY:Borrowers' country") }},
    case {{ code('TC_BORROWERS:Borrowing sector') }} when 'P' then 'private_non_financial' when 'C' then 'non_financial' when 'G' then 'general_government' when 'H' then 'households' when 'N' then 'non_financial_corporations' end as borrower,
    case {{ code('TC_LENDERS:Lending sector') }} when 'A' then 'all_sectors' when 'B' then 'domestic_banks' end as lender,
    case {{ code('VALUATION:Valuation method') }} when 'M' then 'market' when 'N' then 'nominal' end as valuation,
    case {{ code('UNIT_TYPE:Unit type') }} when '770' then 'percent_of_gdp' when '799' then 'percent_of_gdp_ppp' when 'USD' then 'billion_us_dollars' when 'XDC' then 'billion_domestic_currency' end as measure,
    case when {{ code('UNIT_TYPE:Unit type') }} in ('USD', 'XDC') then {{ code('UNIT_MEASURE:Unit of measure') }} end as currency_code,
    case {{ code('TC_ADJUST:Adjustment') }} when 'A' then 'break_adjusted' when 'U' then 'unadjusted' end as adjustment,
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_total_credit') }}
where {{ has_value() }}
