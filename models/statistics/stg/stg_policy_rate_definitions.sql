select distinct
    {{ area('REF_AREA:Reference area') }},
    "SOURCE_REF:Publication Source" as source_name,
    nullif("COMPILATION:Compilation", '') as definition,
    nullif("SUPP_INFO_BREAKS:Supplemental information and breaks", '') as notes
from {{ ref('raw_policy_rates') }}
