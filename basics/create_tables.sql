-- SQL for Data Science
-- Creating Database Tables

USE company_db;

-- 1. Create the employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);

-- 2. Create the departments table
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) UNIQUE NOT NULL
);

-- 3. Check the employees table structure
DESCRIBE employees;

-- 4. Check the departments table structure
DESCRIBE departments;

-- 5. Display all tables
SHOW TABLES;
