{% snapshot part_snapshot %}

{{
    config(
      unique_key='P_PARTKEY',
      strategy='check',
      check_cols='all',
    )
}}

select * from {{ source('RAW', 'PART') }}

{% endsnapshot %}