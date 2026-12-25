select
    {{ area("BORROWERS_CTY:Borrowers' country") }},
    case {{ code('DSR_BORROWERS:Borrowers') }} when 'P' then 'private_non_financial' when 'H' then 'households' when 'N' then 'non_financial_corporations' end as borrower,
    {{ frequency() }},
    {{ period_start() }},
    {{ value() }}
from {{ ref('raw_debt_service_ratios') }}
where {{ has_value() }}
