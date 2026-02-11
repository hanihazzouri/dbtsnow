WITH RegionSource AS (
    SELECT * 
    FROM {{ ref('region_snapshot') }}
),

Renamed AS (
    SELECT 
        DBT_SCD_ID AS region_sk,
        R_REGIONKEY AS region_id,
        R_NAME AS region_name,
        R_COMMENT AS region_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        COALESCE(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        {{ get_snapshot_is_current('DBT_VALID_TO') }} AS is_current
    FROM RegionSource
)

SELECT * FROM Renamed