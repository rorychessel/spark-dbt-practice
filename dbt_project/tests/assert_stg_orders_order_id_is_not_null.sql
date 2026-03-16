-- Trả về các dòng có order_id bị NULL
SELECT *
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_orders').identifier }}
WHERE order_id IS NULL