with Source AS (
        SELECT * FROM {{ ref('partsupp_snapshot') }}
  ),
  Renamed AS (
      SELECT
        DBT_SCD_ID AS part_supplier_sk, 
        composite_key AS part_supplier_id,
        PS_PARTKEY AS part_id,
        PS_SUPPKEY AS supplier_id,
        PS_AVAILQTY AS available_quantity,
        PS_SUPPLYCOST AS supply_cost,
        PS_COMMENT AS part_supplier_comment,
        DBT_UPDATED_AT AS snapshot_timestamp,
        DBT_VALID_FROM AS valid_from,
        COALESCE(DBT_VALID_TO, {{ get_max_date() }} ) AS valid_to,
        {{ get_snapshot_is_current('DBT_VALID_TO') }} AS is_current

      FROM Source
  )
  SELECT * FROM Renamed
    