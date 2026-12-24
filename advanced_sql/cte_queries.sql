-- SQL for Data Science
-- Common Table Expressions (CTEs)

USE company_db;

-- 1. Display employees earning more than 35000
WITH high_salary_employees AS (
    SELECT *
    FROM employees
    WHERE salary > 35000
)
SELECT *
FROM high_salary_employees;

-- 2. Calculate the average salary of each department
WITH department_salary AS (
    SELECT
        department,
        AVG(salary) AS average_salary
    FROM employees
    GROUP BY department
)
SELECT
    department,
    ROUND(average_salary, 2) AS average_salary
FROM department_salary;

-- 3. Find employees earning more than the company average
WITH company_average AS (
    SELECT AVG(salary) AS average_salary
    FROM employees
)
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT average_salary
    FROM company_average
);

-- 4. Find the highest-paid employee in each department
WITH department_ranking AS (
    SELECT
        employee_name,
        department,
        salary,
        DENSE_RANK() OVER (
            PARTITION BY department
            ORDER BY salary DESC
        ) AS salary_rank
    FROM employees
)
SELECT
    employee_name,
    department,
    salary
FROM department_ranking
WHERE salary_rank = 1;

-- 5. Count employees in each department
WITH employee_counts AS (
    SELECT
        department,
        COUNT(*) AS total_employees
    FROM employees
    GROUP BY department
)
SELECT *
FROM employee_counts
ORDER BY total_employees DESC;

-- 6. Combine employee and department information
WITH employee_details AS (
    SELECT
        employee_id,
        employee_name,
        department,
        salary
    FROM employees
)
SELECT
    e.employee_name,
    e.department,
    d.department_id,
    e.salary
FROM employee_details AS e
INNER JOIN departments AS d
    ON e.department = d.department_name;
