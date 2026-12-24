-- SQL for Data Science
-- Practical SQL Joins

USE company_db;


-- ==========================================
-- 1. INNER JOIN
-- Show employees with matching department records
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    e.department,
    d.department_id
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name;


-- ==========================================
-- 2. LEFT JOIN
-- Show all employees, even without a matching department
-- ==========================================

SELECT
    e.employee_name,
    e.department,
    d.department_id
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department = d.department_name;


-- ==========================================
-- 3. RIGHT JOIN
-- Show all departments, even without employees
-- ==========================================

SELECT
    d.department_id,
    d.department_name,
    e.employee_name
FROM employees AS e
RIGHT JOIN departments AS d
    ON e.department = d.department_name;


-- ==========================================
-- 4. FIND EMPLOYEES WITHOUT MATCHING DEPARTMENTS
-- ==========================================

SELECT
    e.employee_id,
    e.employee_name,
    e.department
FROM employees AS e
LEFT JOIN departments AS d
    ON e.department = d.department_name
WHERE d.department_id IS NULL;


-- ==========================================
-- 5. FIND DEPARTMENTS WITHOUT EMPLOYEES
-- ==========================================

SELECT
    d.department_id,
    d.department_name
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_name = e.department
WHERE e.employee_id IS NULL;


-- ==========================================
-- 6. JOIN WITH FILTERING
-- Show employees working in the IT department
-- ==========================================

SELECT
    e.employee_name,
    e.salary,
    d.department_name
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name
WHERE d.department_name = 'IT';


-- ==========================================
-- 7. JOIN WITH AGGREGATE FUNCTIONS
-- Count employees in each department
-- ==========================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS total_employees,
    ROUND(AVG(e.salary), 2) AS average_salary
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_name = e.department
GROUP BY d.department_id, d.department_name;


-- ==========================================
-- 8. JOIN WITH ORDER BY
-- Display employees from highest to lowest salary
-- ==========================================

SELECT
    e.employee_name,
    d.department_name,
    e.salary
FROM employees AS e
INNER JOIN departments AS d
    ON e.department = d.department_name
ORDER BY e.salary DESC;


-- ==========================================
-- 9. FULL OUTER JOIN ALTERNATIVE IN MYSQL
-- Combine results from both sides
-- ==========================================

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


-- ==========================================
-- 10. COUNT EMPLOYEES BY DEPARTMENT
-- Include departments with zero employees
-- ==========================================

SELECT
    d.department_name,
    COUNT(e.employee_id) AS employee_count
FROM departments AS d
LEFT JOIN employees AS e
    ON d.department_name = e.department
GROUP BY d.department_name
ORDER BY employee_count DESC;
