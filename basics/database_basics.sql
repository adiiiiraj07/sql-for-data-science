-- SQL for Data Science - Database Basics

-- 1. Creating a database
CREATE DATABASE company_db;

-- 2. Selecting the database
USE company_db;

-- 3. Displaying available databases
SHOW DATABASES;

-- 4. Creating a table
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50),
    department VARCHAR(50),
    salary DECIMAL(10, 2)
);

-- 5. Displaying table structure
DESCRIBE employees;

-- 6. Displaying available tables
SHOW TABLES;
