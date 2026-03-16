{{ config(
    materialized='incremental_iceberg',
    unique_key='order_id',
    iceberg_table='iceberg_catalog.iceberg_stg.stg_orders',
    incremental_strategy='merge'
) }}

SELECT
    CAST(order_id AS INT)        AS order_id,
    CAST(customer_id AS INT)     AS customer_id,
    CAST(order_date AS DATE)     AS order_date,
    LOWER(status)                AS order_status

FROM iceberg_db.{{ ref('raw_orders').identifier }}

WHERE order_id IS NOT NULL

{% if is_incremental() %}
    AND order_date > (SELECT MAX(order_date) FROM {{ config.get('iceberg_table') }})
{% endif %}