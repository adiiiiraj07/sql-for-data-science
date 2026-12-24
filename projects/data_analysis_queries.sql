-- SQL for Data Science
-- Mini Project: Employee Data Analysis

USE company_db;


-- ==========================================
-- 1. EMPLOYEE OVERVIEW
-- ==========================================

-- Find the total number of employees
SELECT COUNT(*) AS total_employees
FROM employees;

-- Find the number of unique departments
SELECT COUNT(DISTINCT department) AS total_departments
FROM employees;

-- Find the number of cities represented
SELECT COUNT(DISTINCT city) AS total_cities
FROM employees;


-- ==========================================
-- 2. SALARY ANALYSIS
-- ==========================================

-- Calculate the average salary
SELECT ROUND(AVG(salary), 2) AS average_salary
FROM employees;

-- Find the highest and lowest salaries
SELECT
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees;

-- Display the top three highest-paid employees
SELECT employee_name, department, salary
FROM employees
ORDER BY salary DESC
LIMIT 3;

-- Find employees earning above the company average
SELECT employee_name, department, salary
FROM employees
WHERE salary > (
    SELECT AVG(salary)
    FROM employees
)
ORDER BY salary DESC;


-- ==========================================
-- 3. DEPARTMENT ANALYSIS
-- ==========================================

-- Count employees in each department
SELECT
    department,
    COUNT(*) AS total_employees
FROM employees
GROUP BY department;

-- Calculate the average salary of each department
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC;

-- Find the department with the highest average salary
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
ORDER BY average_salary DESC
LIMIT 1;


-- ==========================================
-- 4. CITY-WISE ANALYSIS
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


-- ==========================================
-- 5. EMPLOYEE RANKING
-- ==========================================

-- Rank employees based on their salary
SELECT
    employee_name,
    department,
    salary,
    DENSE_RANK() OVER (
        ORDER BY salary DESC
    ) AS salary_rank
FROM employees;


-- ==========================================
-- 6. DEPARTMENT PERFORMANCE
-- ==========================================

-- Compare salary statistics across departments
SELECT
    department,
    COUNT(*) AS total_employees,
    SUM(salary) AS total_salary,
    ROUND(AVG(salary), 2) AS average_salary,
    MAX(salary) AS highest_salary,
    MIN(salary) AS lowest_salary
FROM employees
GROUP BY department
ORDER BY total_salary DESC;


-- ==========================================
-- 7. BUSINESS INSIGHTS
-- ==========================================

-- Identify departments with an average salary above 35000
SELECT
    department,
    ROUND(AVG(salary), 2) AS average_salary
FROM employees
GROUP BY department
HAVING AVG(salary) > 35000;

-- Identify employees earning at least 40000
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary >= 40000
ORDER BY salary DESC;
