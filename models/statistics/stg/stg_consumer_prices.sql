select
    {{ area('REF_AREA:Reference area') }},
    case {{ code('UNIT_MEASURE:Unit of measure') }} when '628' then 'index' when '771' then 'year_on_year_percent' end as measure,
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_consumer_prices') }}
where {{ has_value() }}
