-- SQL for Data Science
-- Practical Subqueries

USE company_db;


-- ==========================================
-- 1. EMPLOYEES EARNING ABOVE AVERAGE SALARY
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- ==========================================
-- 2. FIND THE HIGHEST-PAID EMPLOYEE
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- ==========================================
-- 3. FIND THE SECOND-HIGHEST DISTINCT SALARY
-- ==========================================

SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);


-- ==========================================
-- 4. EMPLOYEES WORKING IN THE IT DEPARTMENT
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE department IN (
    SELECT department_name
    FROM departments
    WHERE department_name = 'IT'
);


-- ==========================================
-- 5. FIND DEPARTMENTS HAVING EMPLOYEES
-- ==========================================

SELECT department_name
FROM departments AS d
WHERE EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.department = d.department_name
);


-- ==========================================
-- 6. FIND DEPARTMENTS WITHOUT EMPLOYEES
-- ==========================================

SELECT department_name
FROM departments AS d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.department = d.department_name
);


-- ==========================================
-- 7. EMPLOYEES EARNING ABOVE THEIR
-- OWN DEPARTMENT'S AVERAGE SALARY
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees AS e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);


-- ==========================================
-- 8. DEPARTMENTS WITH AVERAGE SALARY ABOVE 35000
-- ==========================================

SELECT department
FROM employees
GROUP BY department
HAVING AVG(salary) > 35000;


-- ==========================================
-- 9. EMPLOYEES EARNING MORE THAN THE
-- AVERAGE FINANCE DEPARTMENT SALARY
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = 'Finance'
);


-- ==========================================
-- 10. FIND EMPLOYEES WHOSE SALARY
-- IS ABOVE THE HIGHEST HR SALARY
-- ==========================================

SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT MAX(salary)
    FROM employees
    WHERE department = 'HR'
);
