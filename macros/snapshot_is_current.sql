{% macro get_snapshot_is_current(col) %}
    CASE WHEN {{col}} IS NULL 
    THEN TRUE
    ELSE FALSE
    END
{% endmacro %}