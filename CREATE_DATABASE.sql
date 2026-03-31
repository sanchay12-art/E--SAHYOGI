-- eSahyogi Database Setup Script
-- Run this in MySQL to create the database

-- Create database if it doesn't exist
CREATE DATABASE IF NOT EXISTS esahyogi 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- Show success message
SELECT 'Database "esahyogi" created successfully!' AS Message;

-- Show all databases to confirm
SHOW DATABASES LIKE 'esahyogi';
