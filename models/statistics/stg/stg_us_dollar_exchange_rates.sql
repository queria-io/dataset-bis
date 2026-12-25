select
    {{ area('REF_AREA:Reference area') }},
    {{ code('CURRENCY:Currency') }} as currency_code,
    {{ frequency() }},
    case {{ code('COLLECTION:Collection') }} when 'A' then 'average' when 'E' then 'end_of_period' end as collection,
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_us_dollar_exchange_rates') }}
where {{ has_value() }}
