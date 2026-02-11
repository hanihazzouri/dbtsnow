{% snapshot nation_snapshot %}

{{
    config(
      unique_key='N_NATIONKEY',
      strategy='check',
      check_cols='all',
    )
}}

select * from {{ source('RAW', 'NATION') }}

{% endsnapshot %}