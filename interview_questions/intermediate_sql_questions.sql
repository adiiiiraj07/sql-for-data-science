-- SQL for Data Science
-- Intermediate SQL Interview Questions

USE company_db;

-- 1. Find the average salary in each department
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department;

-- 2. Find departments having more than one employee
SELECT
    department,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department
HAVING COUNT(*) > 1;

-- 3. Find employees earning more than the company average
SELECT *
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);

-- 4. Find the second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);

-- 5. Display employee names with department IDs
SELECT
    e.employee_name,
    e.department,
    d.department_id
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name;

-- 6. Find the number of employees in each city
SELECT
    city,
    COUNT(*) AS total_employees
FROM employees
GROUP BY city;

-- 7. Find employees earning more than their department average
SELECT
    e.employee_name,
    e.department,
    e.salary
FROM employees AS e
WHERE e.salary > (
    SELECT AVG(e2.salary)
    FROM employees AS e2
    WHERE e2.department = e.department
);

-- 8. Find departments without employees
SELECT
    d.department_name
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_name = e.department
WHERE e.employee_id IS NULL;
