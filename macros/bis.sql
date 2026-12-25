{# BIS の CSV は「コード: 名前」を 1 つの列に入れる #}
{% macro code(column) %}nullif(split_part("{{ column }}", ': ', 1), ''){% endmacro %}

{% macro label(column) %}nullif(substr("{{ column }}", strpos("{{ column }}", ': ') + 2), ''){% endmacro %}

{# 国の集まりのコードは、数字を含むか X で始まる（5R、G2、XM など）。国は ISO 3166-1 の 2 文字 #}
{% macro area(column) %}
    {{ code(column) }} as area_code,
    {{ label(column) }} as area_name,
    case when regexp_full_match({{ code(column) }}, '[A-WYZ][A-Z]') then {{ code(column) }} end as iso2_code
{% endmacro %}

{% macro frequency() %}
    case {{ code('FREQ:Frequency') }} when 'D' then 'daily' when 'M' then 'monthly' when 'Q' then 'quarterly' when 'A' then 'annual' end as frequency
{% endmacro %}

{% macro period_start() %}
    case {{ code('FREQ:Frequency') }}
        when 'D' then try_cast("TIME_PERIOD:Time period or range" as date)
        when 'M' then try_cast("TIME_PERIOD:Time period or range" || '-01' as date)
        when 'Q' then make_date(left("TIME_PERIOD:Time period or range", 4)::int, right("TIME_PERIOD:Time period or range", 1)::int * 3 - 2, 1)
        when 'A' then make_date("TIME_PERIOD:Time period or range"::int, 1, 1)
    end as period_start
{% endmacro %}

{% macro value() %}"OBS_VALUE:Observation Value"::double as value{% endmacro %}

{# 値の無い時期は、行が空か NaN で届く #}
{% macro has_value() %}isfinite(try_cast("OBS_VALUE:Observation Value" as double)){% endmacro %}
