-- SQL for Data Science
-- Basic SQL Interview Questions

USE company_db;

-- 1. Display all employee records
SELECT *
FROM employees;

-- 2. Find employees earning more than 35000
SELECT *
FROM employees
WHERE salary > 35000;

-- 3. Find the highest salary
SELECT MAX(salary) AS highest_salary
FROM employees;

-- 4. Find the lowest salary
SELECT MIN(salary) AS lowest_salary
FROM employees;

-- 5. Calculate the average salary
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees;

-- 6. Count total employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- 7. Find employees working in the IT department
SELECT *
FROM employees
WHERE department = 'IT';

-- 8. Display employees in descending salary order
SELECT *
FROM employees
ORDER BY salary DESC;

-- 9. Find employees whose names start with A
SELECT *
FROM employees
WHERE employee_name LIKE 'A%';

-- 10. Find employees between 22 and 25 years old
SELECT *
FROM employees
WHERE age BETWEEN 22 AND 25;
