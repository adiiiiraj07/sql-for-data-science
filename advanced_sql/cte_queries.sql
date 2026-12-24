-- SQL for Data Science
-- Understanding Common Table Expressions (CTEs)

USE company_db;

-- 1. Display employees earning more than 35000
WITH high_salary_employees AS (
    SELECT employee_name, department, salary
    FROM employees
    WHERE salary > 35000
)
SELECT *
FROM high_salary_employees;


-- 2. Calculate the average salary using a CTE
WITH salary_summary AS (
    SELECT AVG(salary) AS average_salary
    FROM employees
)
SELECT
    employee_name,
    salary,
    salary_summary.average_salary
FROM employees
CROSS JOIN salary_summary
WHERE employees.salary > salary_summary.average_salary;


-- 3. Count employees in each department
WITH department_summary AS (
    SELECT
        department,
        COUNT(*) AS total_employees
    FROM employees
    GROUP BY department
)
SELECT *
FROM department_summary
ORDER BY total_employees DESC;


-- 4. Find departments with an average salary above 35000
WITH department_salary AS (
    SELECT
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
)
SELECT *
FROM department_salary
WHERE average_salary > 35000;


-- 5. Use multiple CTEs to analyze employee salaries
WITH employee_details AS (
    SELECT employee_name, department, salary
    FROM employees
),
salary_summary AS (
    SELECT AVG(salary) AS average_salary
    FROM employees
)
SELECT
    e.employee_name,
    e.department,
    e.salary,
    s.average_salary
FROM employee_details AS e
CROSS JOIN salary_summary AS s
WHERE e.salary > s.average_salary;
