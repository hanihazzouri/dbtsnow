WITH CustomerSource AS (
    SELECT *
    FROM {{ ref('customers_snapshot') }}
    ),
Renamed AS (
    SELECT 
        DBT_SCD_ID AS customer_sk,
        C_CUSTKEY AS customer_id,
        C_NAME AS customer_name,
        C_ADDRESS AS customer_address,
        C_PHONE AS cstomer_phone_number,
        C_ACCTBAL AS customer_account_balance,
        C_MKTSEGMENT AS customer_market_segment,
        C_NATIONKEY AS nation_id,
        C_COMMENT AS customer_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        IFNULL(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        CASE WHEN DBT_VALID_TO IS NULL THEN True ELSE False END AS is_current
        FROM CustomerSource
        )

SELECT * FROM Renamed