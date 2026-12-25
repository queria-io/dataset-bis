select
    {{ area('REF_AREA:Reference area') }},
    case {{ code('EER_TYPE:Type') }} when 'N' then 'nominal' when 'R' then 'real' end as price_type,
    case {{ code('EER_BASKET:Basket') }} when 'N' then 'narrow' when 'B' then 'broad' end as basket,
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_effective_exchange_rates') }}
where {{ has_value() }}
