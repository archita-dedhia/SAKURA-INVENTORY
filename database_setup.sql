-- Sakura Inventory Database Setup
-- This file contains all SQL commands needed to set up and manage the database

-- Create the database if it doesn't exist
CREATE DATABASE IF NOT EXISTS sakura_inventory;

-- Switch to using the sakura_inventory database
USE sakura_inventory;

-- Create users table to store business accounts and authentication information
CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    business_name VARCHAR(100) NOT NULL,    -- Name of the business
    email VARCHAR(100) NOT NULL UNIQUE,     -- Email used for login (must be unique)
    password_hash VARCHAR(255) NOT NULL,    -- Stored password hash
    role VARCHAR(20) NOT NULL,              -- User role (e.g., 'admin', 'user')
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create categories table to organize products
CREATE TABLE IF NOT EXISTS categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,             -- Category name
    description TEXT,                       -- Optional category description
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    business_name VARCHAR(100) NOT NULL     -- Associates category with a business
);

-- Create products table with category relationship
CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,             -- Product name
    description TEXT,                       -- Product description
    price DECIMAL(10,2) NOT NULL,          -- Product price (supports 2 decimal places)
    quantity INT NOT NULL,                  -- Current stock quantity
    category_id INT,                        -- Foreign key to categories table
    business_name VARCHAR(100) NOT NULL,    -- Associates product with a business
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

-- Sample insert commands for testing

-- Insert a sample admin user (password: '123456')
INSERT INTO users (business_name, email, password_hash, role) VALUES
('Sample Business', 'admin@example.com', '123456', 'admin');

-- Insert sample categories
INSERT INTO categories (name, description, business_name) VALUES
('Electronics', 'Electronic devices and accessories', 'Sample Business'),
('Clothing', 'Apparel and fashion items', 'Sample Business'),
('Food', 'Food and beverage items', 'Sample Business');

-- Insert sample products
INSERT INTO products (name, description, price, quantity, category_id, business_name) VALUES
('Laptop', 'High-performance laptop', 999.99, 10, 1, 'Sample Business'),
('T-Shirt', 'Cotton t-shirt', 19.99, 100, 2, 'Sample Business'),
('Coffee', 'Premium coffee beans', 9.99, 50, 3, 'Sample Business');

-- Useful queries for the application

-- Query to get all products for a business with their categories
SELECT p.*, c.name as category_name 
FROM products p 
LEFT JOIN categories c ON p.category_id = c.id 
WHERE p.business_name = 'Sample Business';

-- Query to get product count by category
SELECT c.name, COUNT(p.id) as product_count 
FROM categories c 
LEFT JOIN products p ON c.id = p.category_id 
WHERE c.business_name = 'Sample Business' 
GROUP BY c.id, c.name;

-- Query to find low stock products (quantity < 10)
SELECT * FROM products 
WHERE business_name = 'Sample Business' 
AND quantity < 10;

-- Update queries

-- Update product stock
UPDATE products 
SET quantity = quantity + ? 
WHERE id = ? AND business_name = ?;

-- Update product category
UPDATE products 
SET category_id = ? 
WHERE id = ? AND business_name = ?;

-- Delete queries

-- Delete a product
DELETE FROM products 
WHERE id = ? AND business_name = ?;

-- Delete a category (will set category_id to NULL for associated products)
DELETE FROM categories 
WHERE id = ? AND business_name = ?;

-- Maintenance queries

-- Add index for faster category lookups
CREATE INDEX idx_category_business 
ON categories(business_name);

-- Add index for faster product lookups
CREATE INDEX idx_product_business 
ON products(business_name);

-- Add index for category relationship
CREATE INDEX idx_product_category 
ON products(category_id);