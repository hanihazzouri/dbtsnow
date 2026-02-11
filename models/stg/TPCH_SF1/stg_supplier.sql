WITH SupplierSource AS (
    SELECT * 
    FROM {{ ref('supplier_snapshot') }}
),

Renamed AS (
    SELECT 
        DBT_SCD_ID AS supplier_sk,
        S_SUPPKEY AS supplier_id,
        S_NAME AS supplier_name,
        S_PHONE AS supplier_phone,
        S_ADDRESS AS supplier_address,
        S_ACCTBAL AS supplier_account_balance,
        S_NATIONKEY AS nation_id,
        S_COMMENT AS supplier_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        COALESCE(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        {{ get_snapshot_is_current('DBT_VALID_TO') }} AS is_current
    FROM SupplierSource
)

SELECT * FROM Renamed