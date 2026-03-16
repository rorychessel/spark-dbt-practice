-- Create sample schema and table in PostgreSQL
CREATE SCHEMA IF NOT EXISTS sales;

-- Create a sample sales table
CREATE TABLE sales.orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date DATE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    quantity INTEGER NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    status VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample data
INSERT INTO sales.orders (customer_id, order_date, product_name, quantity, price, total_amount, status) VALUES
(1, '2024-01-15', 'Laptop', 1, 999.99, 999.99, 'completed'),
(2, '2024-01-16', 'Mouse', 2, 25.50, 51.00, 'completed'),
(3, '2024-01-17', 'Keyboard', 1, 75.00, 75.00, 'pending'),
(1, '2024-01-18', 'Monitor', 2, 299.99, 599.98, 'completed'),
(4, '2024-01-19', 'Headphones', 1, 150.00, 150.00, 'shipped'),
(2, '2024-01-20', 'Webcam', 1, 89.99, 89.99, 'completed'),
(5, '2024-01-21', 'Laptop', 1, 999.99, 999.99, 'pending'),
(3, '2024-01-22', 'USB Cable', 3, 12.99, 38.97, 'completed'),
(4, '2024-01-23', 'Desk Lamp', 1, 45.00, 45.00, 'shipped'),
(5, '2024-01-24', 'Chair', 1, 350.00, 350.00, 'completed');

-- Create a customers table
CREATE TABLE sales.customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    country VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Insert sample customer data
INSERT INTO sales.customers (customer_id, first_name, last_name, email, country) VALUES
(1, 'John', 'Doe', 'john.doe@email.com', 'USA'),
(2, 'Jane', 'Smith', 'jane.smith@email.com', 'Canada'),
(3, 'Bob', 'Johnson', 'bob.johnson@email.com', 'UK'),
(4, 'Alice', 'Williams', 'alice.williams@email.com', 'Australia'),
(5, 'Charlie', 'Brown', 'charlie.brown@email.com', 'USA');
