-- =========================================================
-- Employee Management System - MySQL Database Script
-- =========================================================

-- 1. Create Database
CREATE DATABASE IF NOT EXISTS employee_db;
USE employee_db;

-- 2. Create Table
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    salary DOUBLE NOT NULL
);

-- 3. Insert Sample Data
INSERT INTO employees (name, email, department, salary) VALUES
('Rahul Sharma', 'rahul.sharma@example.com', 'IT', 65000.00),
('Priya Singh', 'priya.singh@example.com', 'HR', 55000.00),
('Amit Kumar', 'amit.kumar@example.com', 'Finance', 72000.00),
('Neha Verma', 'neha.verma@example.com', 'Marketing', 60000.00);
