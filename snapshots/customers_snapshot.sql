{% snapshot customers_snapshot %}

{{
    config(
      unique_key='C_CUSTKEY',
      strategy='check',
      check_cols='all',
    )
}}

select * from {{ source('RAW', 'CUSTOMER') }}

{% endsnapshot %}