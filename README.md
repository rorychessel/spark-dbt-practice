# Spark + dbt + Iceberg Ingestion

This project demonstrates how to ingest data from PostgreSQL and Oracle into Apache Iceberg using dbt and Spark. It's designed as a proof of concept for building a lakehouse architecture with incremental data loading.

## What's included

- PostgreSQL and Oracle as source databases
- Spark 3.5 with Iceberg and Thrift JDBC server
- dbt for managing data transformations
- Bronze layer models with incremental ingestion

## Getting started
![](/assets/2025-11-05-13-06-35.png)
The setup script handles everything - downloading JARs, waiting for databases, and inserting sample data:

```bash
./setup.sh
docker-compose up -d
```

Once containers are running, you can run the bronze models:

```bash
docker exec dbt_core dbt run --models tag:bronze
```

## Checking the data

Query the source databases:

```bash
# PostgreSQL
docker exec postgres_source psql -U postgres -d source_db -c "SELECT COUNT(*) FROM sales.orders;"

# Oracle
docker exec oracle_source sqlplus -s oracle_user/oracle@XEPDB1
```

Query the Iceberg tables via Spark Thrift server:

```bash
docker exec spark /opt/bitnami/spark/bin/beeline -u jdbc:hive2://localhost:10000 -e "
SELECT COUNT(*) FROM iceberg_catalog.iceberg_db.bronze_orders;
SELECT * FROM iceberg_catalog.iceberg_db.bronze_orders LIMIT 5;
"
```

## Catalogs configured

The Spark Thrift server has three catalogs:

- `postgres_catalog` - JDBC catalog for PostgreSQL (sales schema)
- `oracle_catalog` - JDBC catalog for Oracle (XEPDB1)
- `iceberg_catalog` - Hadoop-based Iceberg catalog (warehouse at /warehouse)

## Project layout

```
dbt_project/
  models/
    bronze/
      bronze_orders.sql       # Incremental load from PostgreSQL
      bronze_customers.sql    # Incremental load from PostgreSQL

init-scripts/          # PostgreSQL init scripts
init-scripts-oracle/   # Oracle init scripts
spark-jars/           # JDBC drivers (downloaded by setup.sh)
warehouse/            # Iceberg data files
```

## How incremental loading works

The bronze models use `materialized='incremental_iceberg'` with `incremental_strategy='append'`. On each run, dbt loads only new records where `created_at` is greater than the max timestamp in the target table.

Try it yourself:

1. Run the models: `docker exec dbt_core dbt run --models tag:bronze`
2. Insert new data into PostgreSQL
3. Run the models again - only new rows are loaded

## Ports

- PostgreSQL: 5432
- Oracle: 1521
- Spark UI: 8080
- Spark Thrift: 10000

## Cleaning up

```bash
docker-compose down
docker-compose down -v  # Also removes data volumes
```

## Common issues

**Catalogs not showing up**

The Thrift server won't list custom catalogs in `SHOW CATALOGS`, but they work fine. Just reference them directly like `postgres_catalog.sales.orders`.

**Connection timeouts**

Oracle takes a while to start (~2 minutes). The setup script waits for it, but if you restart containers manually, give Oracle time before running dbt.

**JARs missing**

Run `./setup.sh` again to download them.

## What's next

This setup covers the basics of lakehouse ingestion. From here you could:

- Add silver/gold layers for transformed data
- Implement partitioning strategies for better performance
- Set up CDC for real-time ingestion
- Add data quality tests
- Configure retention policies
