-- SQL for Data Science
-- CASE Statements

USE company_db;

-- 1. Classify employees according to their salary
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 45000 THEN 'High Salary'
        WHEN salary >= 35000 THEN 'Average Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees;

-- 2. Classify employees according to their age
SELECT
    employee_name,
    age,
    CASE
        WHEN age < 23 THEN 'Young'
        WHEN age BETWEEN 23 AND 25 THEN 'Middle Age Group'
        ELSE 'Experienced'
    END AS age_category
FROM employees;

-- 3. Display department descriptions
SELECT
    employee_name,
    department,
    CASE department
        WHEN 'IT' THEN 'Technology Department'
        WHEN 'HR' THEN 'Human Resources'
        WHEN 'Finance' THEN 'Financial Department'
        ELSE 'Other Department'
    END AS department_description
FROM employees;

-- 4. Categorise employees according to their city
SELECT
    employee_name,
    city,
    CASE city
        WHEN 'Mumbai' THEN 'Maharashtra'
        WHEN 'Pune' THEN 'Maharashtra'
        WHEN 'Delhi' THEN 'Delhi NCR'
        ELSE 'Other Location'
    END AS location_category
FROM employees;

-- 5. Display salary categories in descending salary order
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 45000 THEN 'High'
        WHEN salary >= 35000 THEN 'Medium'
        ELSE 'Low'
    END AS salary_level
FROM employees
ORDER BY salary DESC;

-- 6. Count employees in each department using conditional aggregation
SELECT
    COUNT(*) AS total_employees,
    SUM(CASE WHEN department = 'IT' THEN 1 ELSE 0 END) AS it_employees,
    SUM(CASE WHEN department = 'HR' THEN 1 ELSE 0 END) AS hr_employees,
    SUM(CASE WHEN department = 'Finance' THEN 1 ELSE 0 END) AS finance_employees
FROM employees;
