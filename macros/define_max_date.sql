{% macro get_max_date() %}
    cast('9999-12-31' as timestamp)
{% endmacro %}