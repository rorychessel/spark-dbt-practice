{{ config(
    materialized='incremental_iceberg',
    unique_key='order_id',
    incremental_strategy='merge',
    iceberg_table='iceberg_catalog.marts.fct_orders' 
) }}

SELECT
    stg.order_id, 
    stg.customer_id, 
    stg.order_date, 
    stg.order_status, 
    inter.total_order_amount, 
    inter.created_at

FROM iceberg_catalog.iceberg_stg.{{ ref('stg_orders').identifier }} AS stg

LEFT JOIN iceberg_catalog.intermediate.{{ ref('int_order_amounts').identifier }} AS inter
    ON stg.order_id = inter.order_id

{% if is_incremental() %}
    WHERE stg.order_date > (SELECT MAX(order_date) FROM {{ config.get('iceberg_table') }})
{% endif %}