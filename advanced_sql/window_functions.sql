-- SQL for Data Science
-- Window Functions

USE company_db;

-- 1. Assign a unique row number to each employee
SELECT
    employee_name,
    department,
    salary,
    ROW_NUMBER() OVER (
        ORDER BY salary DESC
    ) AS row_number
FROM employees;

-- 2. Rank employees according to their salary
SELECT
    employee_name,
    salary,
    RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

-- 3. Rank employees without skipping rank numbers
SELECT
    employee_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS dense_salary_rank
FROM employees;

-- 4. Rank employees within each department
SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;

-- 5. Compare each employee's salary with their department average
SELECT
    employee_name,
    department,
    salary,
    ROUND(
        AVG(salary) OVER (
            PARTITION BY department
        ), 2
    ) AS department_average
FROM employees;

-- 6. Calculate a running total of employee salaries
SELECT
    employee_name,
    salary,
    SUM(salary) OVER (
        ORDER BY employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_total
FROM employees;

-- 7. Compare each employee's salary with the previous employee
SELECT
    employee_name,
    salary,
    LAG(salary) OVER (
        ORDER BY employee_id
    ) AS previous_salary
FROM employees;

-- 8. Compare each employee's salary with the next employee
SELECT
    employee_name,
    salary,
    LEAD(salary) OVER (
        ORDER BY employee_id
    ) AS next_salary
FROM employees;
