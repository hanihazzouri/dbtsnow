{% snapshot partsupp_snapshot %}

{{
    config(
      unique_key='composite_key',
      strategy='check',
      check_cols='all',
    )
}}

SELECT *, 
{{ dbt.hash("CAST(ps_partkey AS STRING) || '-' || CAST(ps_suppkey AS STRING)") }} AS composite_key
FROM {{ source('RAW', 'PARTSUPP') }}

{% endsnapshot %}