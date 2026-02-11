WITH Source AS (
        SELECT * FROM {{ source('RAW', 'LINEITEM') }}
  ),
  Renamed AS (
      SELECT
        L_ORDERKEY AS order_id,
        L_PARTKEY AS part_id,
        L_SUPPKEY AS supplier_id,
        L_LINENUMBER AS line_item_number,
        L_QUANTITY AS line_item_quantity,
        CAST(L_EXTENDEDPRICE AS DECIMAL(15, 2)) AS line_item_extended_price,
        CAST(L_DISCOUNT AS DECIMAL(15, 2)) AS line_item_discount,
        CAST(L_TAX AS DECIMAL(15, 2)) AS line_item_tax,
        L_RETURNFLAG AS line_item_return_flag_code,
        L_LINESTATUS AS line_item_status_code,
        L_SHIPDATE AS line_item_shipping_date,
        L_COMMITDATE AS line_item_commit_date,
        L_RECEIPTDATE AS line_item_receipt_date,
        L_SHIPINSTRUCT AS line_item_shipping_instructions,
        L_SHIPMODE AS line_item_shipping_mode,
        L_COMMENT AS line_item_comment

      FROM Source
  )
  select * FROM Renamed
    