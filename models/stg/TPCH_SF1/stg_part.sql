with Source as (
        SELECT * FROM {{ ref('part_snapshot') }}
  ),
  Renamed as (
      SELECT
        DBT_SCD_ID AS part_sk,
        P_PARTKEY AS part_id,
        P_NAME AS part_name,
        P_MFGR AS part_manufacturer,
        P_BRAND AS part_brand,
        P_TYPE AS part_type,
        P_SIZE AS part_size,
        P_CONTAINER AS part_container,
        CAST(P_RETAILPRICE AS DECIMAL(15, 2)) AS part_retail_price,
        P_COMMENT AS part_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        COALESCE(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        {{ get_snapshot_is_current('DBT_VALID_TO') }} AS is_current

      FROM Source)

  select * FROM Renamed
    