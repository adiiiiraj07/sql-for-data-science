-- SQL for Data Science - Sorting and Limiting

USE company_db;

-- 1. Sort employees by salary (ascending)
SELECT * FROM employees
ORDER BY salary ASC;

-- 2. Sort employees by salary (descending)
SELECT * FROM employees
ORDER BY salary DESC;

-- 3. Sort employees alphabetically
SELECT * FROM employees
ORDER BY employee_name ASC;

-- 4. Display top 3 highest-paid employees
SELECT * FROM employees
ORDER BY salary DESC
LIMIT 3;

-- 5. Display the lowest-paid employee
SELECT * FROM employees
ORDER BY salary ASC
LIMIT 1;

-- 6. Display first 2 employees
SELECT * FROM employees
LIMIT 2;

-- 7. Display employees sorted by department and salary
SELECT * FROM employees
ORDER BY department ASC, salary DESC;
