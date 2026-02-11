WITH NationSource AS (
    SELECT * 
    FROM {{ ref('nation_snapshot') }}
),

Renamed AS (
    SELECT 
        DBT_SCD_ID AS nation_sk,
        N_NATIONKEY AS nation_id,
        N_REGIONKEY AS region_id,
        N_NAME AS nation_name,
        N_COMMENT AS nation_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        COALESCE(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        {{ get_snapshot_is_current('DBT_VALID_TO') }} AS is_current
    FROM NationSource
)

SELECT * FROM Renamed