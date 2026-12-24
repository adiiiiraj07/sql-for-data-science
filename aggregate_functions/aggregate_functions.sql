-- SQL for Data Science
-- Working with Aggregate Functions

USE company_db;

-- 1. Count the total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 2. Calculate the total salary paid to all employees
SELECT SUM(salary) AS total_salary
FROM employees;

-- 3. Find the average salary of employees
SELECT AVG(salary) AS average_salary
FROM employees;

-- 4. Find the highest salary in the company
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 5. Find the lowest salary in the company
SELECT MIN(salary) AS lowest_salary
FROM employees;

-- 6. Count employees working in the IT department
SELECT COUNT(*) AS it_employees
FROM employees
WHERE department = 'IT';

-- 7. Calculate the average salary of employees from Mumbai
SELECT AVG(salary) AS average_mumbai_salary
FROM employees
WHERE city = 'Mumbai';
