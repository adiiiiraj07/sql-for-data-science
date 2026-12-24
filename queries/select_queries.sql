-- SQL for Data Science - SELECT Queries

USE company_db;

-- 1. Display all employee records
SELECT * FROM employees;

-- 2. Display specific columns
SELECT employee_name, salary
FROM employees;

-- 3. Display employee names
SELECT employee_name
FROM employees;

-- 4. Display unique departments
SELECT DISTINCT department
FROM employees;

-- 5. Display employee names with aliases
SELECT employee_name AS Name,
       salary AS Monthly_Salary
FROM employees;

-- 6. Count total employees
SELECT COUNT(*) AS Total_Employees
FROM employees;
