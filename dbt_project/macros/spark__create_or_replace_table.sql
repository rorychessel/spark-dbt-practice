{% macro spark__create_or_replace_table_as_sql(temporary, relation, compiled_code) -%}
  {%- set iceberg_catalog = config.get('iceberg_catalog', none) -%}
  {%- set iceberg_schema = config.get('iceberg_schema', none) -%}
  {%- set file_format = config.get('file_format', 'parquet') -%}

  {%- if iceberg_catalog and iceberg_schema -%}
    CREATE OR REPLACE TABLE {{ iceberg_catalog }}.{{ iceberg_schema }}.{{ relation.identifier }}
    USING {{ file_format }}
    AS {{ compiled_code }}
  {%- else -%}
    CREATE OR REPLACE TABLE {{ relation }}
    USING {{ file_format }}
    AS {{ compiled_code }}
  {%- endif -%}
{%- endmacro %}
