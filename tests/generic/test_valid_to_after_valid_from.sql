{% test record_valid_dates(model, start_column, end_column) %}

select *
from {{ model }}
where {{ end_column }} <= {{ start_column }}

{% endtest %}