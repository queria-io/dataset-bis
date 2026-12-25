select * from {{ ref('stg_policy_rate_definitions') }} order by area_code
