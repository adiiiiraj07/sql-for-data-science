-- SQL for Data Science - Creating Tables

USE company_db;

-- Creating employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id INT PRIMARY KEY,
    employee_name VARCHAR(50) NOT NULL,
    age INT,
    department VARCHAR(50),
    salary DECIMAL(10, 2),
    city VARCHAR(50)
);

-- Creating departments table
CREATE TABLE IF NOT EXISTS departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(50) UNIQUE NOT NULL
);

-- Displaying table structures
DESCRIBE employees;
DESCRIBE departments;

-- Displaying all tables
SHOW TABLES;
