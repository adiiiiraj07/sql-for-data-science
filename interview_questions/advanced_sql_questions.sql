-- SQL for Data Science
-- Advanced SQL Interview Questions

USE company_db;

-- 1. Rank employees according to salary
SELECT
    employee_name,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

-- 2. Find the highest-paid employee in each department
WITH ranked_employees AS (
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
FROM ranked_employees
WHERE salary_rank = 1;

-- 3. Find employees earning more than the Finance department average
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

-- 4. Calculate a running salary total
SELECT
    employee_name,
    salary,
    SUM(salary) OVER (
        ORDER BY employee_id
        ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
    ) AS running_salary_total
FROM employees;

-- 5. Compare each employee's salary with the previous employee
SELECT
    employee_name,
    salary,
    LAG(salary) OVER (
        ORDER BY employee_id
    ) AS previous_salary
FROM employees;

-- 6. Find the percentage contribution of each department
-- to the total employee salary expenditure.
SELECT
    department,
    SUM(salary) AS department_salary,
    ROUND(
        SUM(salary) * 100.0 /
        SUM(SUM(salary)) OVER (),
        2
    ) AS salary_percentage
FROM employees
GROUP BY department;

-- 7. Find employees whose salary is above
-- their department's maximum is not applicable here.
-- Instead, identify employees tied for the highest salary.
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary = (
    SELECT MAX(e2.salary)
    FROM employees AS e2
    WHERE e2.department = employees.department
);

-- 8. Count employees by salary category
SELECT
    CASE
        WHEN salary >= 45000 THEN 'High'
        WHEN salary >= 35000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_category,
    COUNT(*) AS employee_count
FROM employees
GROUP BY salary_category
ORDER BY employee_count DESC;
