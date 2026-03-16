#!/bin/bash

# Setup script: Downloads JARs, waits for DBs, inserts sample data
set -e

echo "Starting setup..."
echo ""

# Download JARs
mkdir -p spark-jars

[ ! -f "spark-jars/iceberg-spark-runtime-3.5_2.12-1.4.3.jar" ] && \
  curl -sL -o spark-jars/iceberg-spark-runtime-3.5_2.12-1.4.3.jar \
  https://repo1.maven.org/maven2/org/apache/iceberg/iceberg-spark-runtime-3.5_2.12/1.4.3/iceberg-spark-runtime-3.5_2.12-1.4.3.jar

[ ! -f "spark-jars/postgresql-42.7.1.jar" ] && \
  curl -sL -o spark-jars/postgresql-42.7.1.jar \
  https://jdbc.postgresql.org/download/postgresql-42.7.1.jar

[ ! -f "spark-jars/ojdbc8.jar" ] && \
  curl -sL -o spark-jars/ojdbc8.jar \
  https://repo1.maven.org/maven2/com/oracle/database/jdbc/ojdbc8/21.9.0.0/ojdbc8-21.9.0.0.jar

echo "JARs ready"

# Wait for PostgreSQL
echo "Waiting for PostgreSQL..."
for i in {1..30}; do
  docker exec postgres_source pg_isready -U postgres > /dev/null 2>&1 && break
  sleep 2
done

# Wait for Oracle
echo "Waiting for Oracle..."
for i in {1..30}; do
  docker logs oracle_source 2>&1 | grep -q "DATABASE IS READY TO USE" && break
  sleep 5
done

# Insert additional data
echo "Inserting sample data..."

docker exec postgres_source psql -U postgres -d source_db -q <<EOF
INSERT INTO sales.orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(3, '2024-01-25', 'External SSD', 1, 120.00, 120.00, 'completed'),
(1, '2024-01-26', 'Wireless Keyboard', 1, 65.00, 65.00, 'shipped'),
(5, '2024-01-27', 'Gaming Mouse', 1, 85.50, 85.50, 'pending');

INSERT INTO sales.customers (first_name, last_name, email, country) VALUES
('David', 'Miller', 'david.miller@email.com', 'Germany');
EOF

docker exec oracle_source sqlplus -s oracle_user/oracle@XEPDB1 <<EOF > /dev/null
INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status)
VALUES (3, TO_DATE('2024-01-25', 'YYYY-MM-DD'), 'Tablet', 1, 450.00, 450.00, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status)
VALUES (2, TO_DATE('2024-01-26', 'YYYY-MM-DD'), 'Smart Watch', 1, 299.99, 299.99, 'shipped');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status)
VALUES (4, TO_DATE('2024-01-27', 'YYYY-MM-DD'), 'Bluetooth Speaker', 2, 75.00, 150.00, 'pending');

INSERT INTO customers (first_name, last_name, email, country)
VALUES ('Emma', 'Davis', 'emma.davis@email.com', 'France');

COMMIT;
EXIT;
EOF

echo ""
echo "Setup complete!"
echo ""
echo "PostgreSQL orders: $(docker exec postgres_source psql -U postgres -d source_db -t -c 'SELECT COUNT(*) FROM sales.orders;' | xargs)"
echo "PostgreSQL customers: $(docker exec postgres_source psql -U postgres -d source_db -t -c 'SELECT COUNT(*) FROM sales.customers;' | xargs)"
echo ""
echo "Next: docker exec dbt_core dbt run --models tag:bronze"
