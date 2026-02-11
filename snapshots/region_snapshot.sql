{% snapshot region_snapshot %}

{{
    config(
      unique_key='R_REGIONKEY',
      strategy='check',
      check_cols='all',
    )
}}

select * from {{ source('RAW', 'REGION') }}

{% endsnapshot %}