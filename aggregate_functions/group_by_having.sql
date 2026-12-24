-- SQL for Data Science
-- Grouping Data with GROUP BY and HAVING

USE company_db;

-- 1. Count the number of employees in each department
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- 2. Calculate the average salary in each department
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department;

-- 3. Find the total salary paid by each department
SELECT department, SUM(salary) AS total_salary
FROM employees
GROUP BY department;

-- 4. Find the highest salary in each department
SELECT department, MAX(salary) AS highest_salary
FROM employees
GROUP BY department;

-- 5. Show departments having more than one employee
SELECT department, COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;

-- 6. Show departments where the average salary is above 35000
SELECT department, AVG(salary) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 35000;

-- 7. Count employees in each city
SELECT city, COUNT(*) AS total_employees
FROM employees
GROUP BY city;

-- 8. Group employees by department and city
SELECT department, city, COUNT(*) AS total_employees
FROM employees
GROUP BY department, city
ORDER BY department, city;
