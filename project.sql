-- Create database if not exists
CREATE DATABASE IF NOT EXISTS dbms_lab;

-- Use the database
USE dbms_lab;

-- Create products table
CREATE TABLE IF NOT EXISTS products (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Add a new product
INSERT INTO products (name, price) VALUES ('Mouse', 25.99);

-- Update existing product
UPDATE products SET price = 29.99 WHERE name = 'Mouse';

-- Delete a product
DELETE FROM products WHERE id = 1;

-- View all products (though you can already see this in the UI)
SELECT * FROM products;

-- Add multiple products at once
INSERT INTO products (name, price) VALUES 
('Keyboard', 49.99),
('Monitor', 299.99),
('Headphones', 79.99);

SELECT @@SQL_SAFE_UPDATES;

SET SQL_SAFE_UPDATES = 0;

select name from products where price = (select max(price) from products)