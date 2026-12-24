-- SQL for Data Science
-- Understanding SQL Subqueries

USE company_db;

-- 1. Find employees earning more than the average salary
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
);


-- 2. Find the employee receiving the highest salary
SELECT employee_name, salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);


-- 3. Find employees working in departments that exist
-- in the departments table.
SELECT employee_name, department
FROM employees
WHERE department IN (
    SELECT department_name
    FROM departments
);


-- 4. Find employees who are not working in the IT department
SELECT employee_name, department
FROM employees
WHERE department NOT IN (
    SELECT department_name
    FROM departments
    WHERE department_name = 'IT'
);


-- 5. Find employees earning more than the average IT salary
SELECT employee_name, department, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = 'IT'
);


-- 6. Find departments that have at least one employee
SELECT department_name
FROM departments AS d
WHERE EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.department = d.department_name
);


-- 7. Find departments that have no employees
SELECT department_name
FROM departments AS d
WHERE NOT EXISTS (
    SELECT 1
    FROM employees AS e
    WHERE e.department = d.department_name
);


-- 8. Find employees earning more than the
-- average salary of their own department.
SELECT employee_name, department, salary
FROM employees AS e
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
    WHERE department = e.department
);


-- 9. Find the second-highest distinct salary
SELECT MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);


-- 10. Display employees whose salary is above
-- the average salary of all employees.
SELECT employee_name, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;
