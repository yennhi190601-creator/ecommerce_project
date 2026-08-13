{% macro cast_to_timestamp(columns) %}
    {% for source_column, target_column in columns.items() %}
        cast({{ source_column }} as timestamp) as {{ target_column }}
        {%- if not loop.last -%}, {% endif -%}
    {% endfor %}
{% endmacro %}