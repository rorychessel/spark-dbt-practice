{{ config(
    materialized='incremental_iceberg',
    unique_key='order_id',
    incremental_strategy='merge',
    iceberg_table='iceberg_catalog.intermediate.int_order_amounts'
) }}

SELECT
    order_id,
    SUM(price * quantity) AS total_order_amount,
    MAX(created_at) AS created_at

-- Thủ thuật kết hợp: Hardcode tọa độ + gọi identifier để dbt vẫn vẽ được luồng chạy
FROM iceberg_catalog.iceberg_stg.{{ ref('stg_order_items').identifier }}

WHERE order_id IS NOT NULL

{% if is_incremental() %}
    AND created_at > (SELECT MAX(created_at) FROM {{ config.get('iceberg_table') }})
{% endif %}

GROUP BY order_id