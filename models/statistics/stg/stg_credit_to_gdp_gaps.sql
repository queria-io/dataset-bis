select
    {{ area("BORROWERS_CTY:Borrowers' country") }},
    case {{ code('CG_DTYPE:Credit gap data type') }} when 'A' then 'actual' when 'B' then 'trend' when 'C' then 'gap' end as measure,
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_credit_to_gdp_gaps') }}
where {{ has_value() }}
