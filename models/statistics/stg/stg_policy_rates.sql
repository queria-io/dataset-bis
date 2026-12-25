select
    {{ area('REF_AREA:Reference area') }},
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_policy_rates') }}
where {{ has_value() }}
