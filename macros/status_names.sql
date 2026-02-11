-- order status 
{% macro order_status_name(col) %}

    CASE {{col}}
        WHEN 'F' THEN 'Fulfilled'
        WHEN 'O' THEN 'Open'
        WHEN 'P' THEN 'Pending'
        ELSE 'Unknown'
END

{% endmacro %}

-- return status
{% macro return_status_name(col) %}
    CASE {{col}}
        WHEN 'N' THEN 'No Return Status'
        WHEN 'R' THEN 'Returned'
        WHEN 'A' THEN 'Return Accepted'
        ELSE 'Unknown'
    END
{% endmacro %}

-- line item status name
{% macro line_item_status_name(col) %}
    CASE {{col}}
        WHEN 'O' THEN 'Open'
        WHEN 'F' THEN 'Fulfilled'
        ELSE 'Unknown'
    END
{% endmacro %}