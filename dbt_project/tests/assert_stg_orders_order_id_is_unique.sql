-- Gom nhóm theo order_id, trả về những ID xuất hiện nhiều hơn 1 lần
SELECT 
    order_id,
    COUNT(*) as count_id
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_orders').identifier }}
WHERE order_id IS NOT NULL
GROUP BY order_id
HAVING COUNT(*) > 1