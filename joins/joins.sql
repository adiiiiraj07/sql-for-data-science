-- SQL for Data Science
-- Understanding SQL Joins

USE company_db;

-- 1. INNER JOIN
-- Display employees whose department matches a department record.
SELECT
    employees.employee_name,
    employees.department,
    departments.department_id
FROM employees
INNER JOIN departments
    ON employees.department = departments.department_name;


-- 2. LEFT JOIN
-- Display all employees, including those without a matching department.
SELECT
    employees.employee_name,
    employees.department,
    departments.department_id
FROM employees
LEFT JOIN departments
    ON employees.department = departments.department_name;


-- 3. RIGHT JOIN
-- Display all departments, including those without employees.
SELECT
    employees.employee_name,
    departments.department_name,
    departments.department_id
FROM employees
RIGHT JOIN departments
    ON employees.department = departments.department_name;


-- 4. INNER JOIN with aliases
-- Use shorter table names to make the query easier to read.
SELECT
    e.employee_name,
    e.salary,
    d.department_id
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name;


-- 5. JOIN with WHERE
-- Display employees who belong to the IT department.
SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name
WHERE d.department_name = 'IT';


-- 6. JOIN with ORDER BY
-- Display matching employees from highest to lowest salary.
SELECT
    e.employee_name,
    e.department,
    e.salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name
ORDER BY e.salary DESC;


-- 7. COUNT employees in each department
-- Include departments that currently have no employees.
SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_name = e.department
GROUP BY d.department_name;


-- 8. FULL OUTER JOIN alternative in MySQL
-- MySQL does not directly support FULL OUTER JOIN.
-- Combine LEFT JOIN and RIGHT JOIN using UNION.
SELECT
    e.employee_name,
    e.department,
    d.department_name
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department = d.department_name

UNION

SELECT
    e.employee_name,
    e.department,
    d.department_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department = d.department_name;
