-- Gom nhóm theo item_id, trả về những ID xuất hiện nhiều hơn 1 lần
SELECT 
    item_id,
    COUNT(*) as count_id
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_order_items').identifier }}
WHERE item_id IS NOT NULL
GROUP BY item_id
HAVING COUNT(*) > 1