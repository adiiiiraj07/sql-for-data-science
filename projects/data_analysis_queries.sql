-- SQL for Data Science
-- Project: Employee Data Analysis Using SQL

USE company_db;

-- ==========================================
-- 1. BASIC DATA EXPLORATION
-- ==========================================

-- View all employee records
SELECT *
FROM employees;

-- Count the total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Find the number of unique departments
SELECT COUNT(DISTINCT department) AS total_departments
FROM employees;

-- Find the number of unique cities
SELECT COUNT(DISTINCT city) AS total_cities
FROM employees;


-- ==========================================
-- 2. SALARY ANALYSIS
-- ==========================================

-- Calculate the overall salary statistics
SELECT
    COUNT(*) AS total_employees,
    ROUND(AVG(salary), 2) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary,
    SUM(salary) AS total_salary
FROM employees;

-- Find employees earning above the average salary
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;

-- Find the highest-paid employee
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary = (
    SELECT MAX(salary)
    FROM employees
);

-- Find the second-highest distinct salary
SELECT
    MAX(salary) AS second_highest_salary
FROM employees
WHERE salary < (
    SELECT MAX(salary)
    FROM employees
);


-- ==========================================
-- 3. DEPARTMENT ANALYSIS
-- ==========================================

-- Count employees in each department
SELECT
    department,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department
ORDER BY total_employees DESC;

-- Calculate average salary by department
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC;

-- Find the highest salary in each department
SELECT
    department,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department;

-- Find departments with an average salary above 35000
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 35000;


-- ==========================================
-- 4. LOCATION ANALYSIS
-- ==========================================

-- Count employees in each city
SELECT
    city,
    COUNT(*) AS total_employees
FROM employees
GROUP BY city
ORDER BY total_employees DESC;

-- Calculate average salary by city
SELECT
    city,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY city
ORDER BY average_salary DESC;

-- Find employees working in Mumbai
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE city = 'Mumbai';


-- ==========================================
-- 5. EMPLOYEE RANKING
-- ==========================================

-- Rank all employees according to salary
SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;

-- Rank employees within their departments
SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (
        PARTITION BY department
        ORDER BY salary DESC
    ) AS department_rank
FROM employees;


-- ==========================================
-- 6. EMPLOYEE CLASSIFICATION
-- ==========================================

-- Classify employees based on salary
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 45000 THEN 'High Salary'
        WHEN salary >= 35000 THEN 'Average Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees
ORDER BY salary DESC;

-- Classify employees based on age
SELECT
    employee_name,
    age,
    CASE
        WHEN age < 23 THEN 'Below 23'
        WHEN age BETWEEN 23 AND 25 THEN '23 to 25'
        ELSE 'Above 25'
    END AS age_category
FROM employees;


-- ==========================================
-- 7. ADVANCED ANALYSIS
-- ==========================================

-- Compare employee salaries with department averages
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

-- Find the highest-paid employee in each department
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

-- Compare each employee's salary with the previous employee
SELECT
    employee_name,
    salary,
    LAG(salary) OVER (
        ORDER BY employee_id
    ) AS previous_employee_salary
FROM employees;


-- ==========================================
-- 8. FINAL BUSINESS SUMMARY
-- ==========================================

-- Prepare a department-level business summary
SELECT
    department,
    COUNT(*) AS employee_count,
    ROUND(AVG(salary), 2) AS average_salary,
    SUM(salary) AS total_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC;
