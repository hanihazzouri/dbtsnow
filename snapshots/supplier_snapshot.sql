{% snapshot supplier_snapshot %}

{{
    config(
      unique_key='S_SUPPKEY',
      strategy='check',
      check_cols='all',
    )
}}

select * from {{ source('RAW', 'SUPPLIER') }}

{% endsnapshot %}