-- Create sample sales orders table in Oracle
CREATE TABLE orders (
    order_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id NUMBER NOT NULL,
    order_date DATE NOT NULL,
    product_name VARCHAR2(100) NOT NULL,
    quantity NUMBER NOT NULL,
    price NUMBER(10, 2) NOT NULL,
    total_amount NUMBER(10, 2) NOT NULL,
    status VARCHAR2(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(1, TO_DATE('2024-01-15', 'YYYY-MM-DD'), 'Laptop', 1, 999.99, 999.99, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(2, TO_DATE('2024-01-16', 'YYYY-MM-DD'), 'Mouse', 2, 25.50, 51.00, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(3, TO_DATE('2024-01-17', 'YYYY-MM-DD'), 'Keyboard', 1, 75.00, 75.00, 'pending');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(1, TO_DATE('2024-01-18', 'YYYY-MM-DD'), 'Monitor', 2, 299.99, 599.98, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(4, TO_DATE('2024-01-19', 'YYYY-MM-DD'), 'Headphones', 1, 150.00, 150.00, 'shipped');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(2, TO_DATE('2024-01-20', 'YYYY-MM-DD'), 'Webcam', 1, 89.99, 89.99, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(5, TO_DATE('2024-01-21', 'YYYY-MM-DD'), 'Laptop', 1, 999.99, 999.99, 'pending');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(3, TO_DATE('2024-01-22', 'YYYY-MM-DD'), 'USB Cable', 3, 12.99, 38.97, 'completed');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(4, TO_DATE('2024-01-23', 'YYYY-MM-DD'), 'Desk Lamp', 1, 45.00, 45.00, 'shipped');

INSERT INTO orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(5, TO_DATE('2024-01-24', 'YYYY-MM-DD'), 'Chair', 1, 350.00, 350.00, 'completed');

-- Create a customers table
CREATE TABLE customers (
    customer_id NUMBER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    first_name VARCHAR2(50) NOT NULL,
    last_name VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    country VARCHAR2(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample customer data
INSERT INTO customers (first_name, last_name, email, country) VALUES
('John', 'Doe', 'john.doe@email.com', 'USA');

INSERT INTO customers (first_name, last_name, email, country) VALUES
('Jane', 'Smith', 'jane.smith@email.com', 'Canada');

INSERT INTO customers (first_name, last_name, email, country) VALUES
('Bob', 'Johnson', 'bob.johnson@email.com', 'UK');

INSERT INTO customers (first_name, last_name, email, country) VALUES
('Alice', 'Williams', 'alice.williams@email.com', 'Australia');

INSERT INTO customers (first_name, last_name, email, country) VALUES
('Charlie', 'Brown', 'charlie.brown@email.com', 'USA');

COMMIT;
