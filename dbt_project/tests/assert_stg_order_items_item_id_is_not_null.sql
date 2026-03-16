-- Trả về các dòng có item_id bị NULL
SELECT *
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_order_items').identifier }}
WHERE item_id IS NULL