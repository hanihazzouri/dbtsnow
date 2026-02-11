WITH Orders AS (
        SELECT * FROM {{ source('RAW', 'ORDERS') }}
  ),
  Renamed AS (
      SELECT
        O_ORDERKEY AS order_id,
        O_CUSTKEY AS customer_id,
        O_ORDERSTATUS AS order_status_code,
        CAST(O_TOTALPRICE AS DECIMAL(15, 2)) AS total_price,
        CAST(O_ORDERDATE AS DATE) AS order_date ,
        O_ORDERPRIORITY AS order_priority,
        O_CLERK AS order_clerk,
        O_SHIPPRIORITY AS order_shipping_priority,
        O_COMMENT AS order_comment
      FROM Orders
  )
  select * FROM Renamed
    