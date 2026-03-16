{{ config(
    materialized='incremental_iceberg',
    unique_key='item_id',
    iceberg_table='iceberg_catalog.iceberg_stg.stg_order_items',
    incremental_strategy='merge'
) }}

SELECT
    CAST(id AS INT)              AS item_id,
    CAST(order_id AS INT)        AS order_id,
    product_id                   AS product_id,
    CAST(price AS DOUBLE)        AS price,
    CAST(quantity AS INT)        AS quantity,
    CAST(created_at AS DATE)     AS created_at

FROM iceberg_db.{{ ref('raw_order_items').identifier }}

WHERE id IS NOT NULL

{% if is_incremental() %}
    AND created_at > (SELECT MAX(created_at) FROM {{ config.get('iceberg_table') }})
{% endif %}