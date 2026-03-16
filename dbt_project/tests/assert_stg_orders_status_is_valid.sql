-- Trả về các dòng có order_status KHÔNG NẰM TRONG danh sách cho phép
SELECT *
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_orders').identifier }}
WHERE order_status NOT IN ('placed', 'shipped', 'completed', 'returned')
   OR order_status IS NULL