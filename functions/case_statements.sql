-- SQL for Data Science
-- Using CASE Statements

USE company_db;

-- 1. Categorize employees based on their salary
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 45000 THEN 'High Salary'
        WHEN salary >= 35000 THEN 'Average Salary'
        ELSE 'Low Salary'
    END AS salary_category
FROM employees;


-- 2. Categorize employees based on their age
SELECT
    employee_name,
    age,
    CASE
        WHEN age < 23 THEN 'Junior'
        WHEN age BETWEEN 23 AND 25 THEN 'Mid-Level'
        ELSE 'Senior'
    END AS age_category
FROM employees;


-- 3. Identify employees working in the IT department
SELECT
    employee_name,
    department,
    CASE
        WHEN department = 'IT' THEN 'Technical Team'
        WHEN department = 'HR' THEN 'Human Resources'
        WHEN department = 'Finance' THEN 'Finance Team'
        ELSE 'Other Department'
    END AS department_category
FROM employees;


-- 4. Classify employees based on salary eligibility
SELECT
    employee_name,
    salary,
    CASE
        WHEN salary >= 40000 THEN 'Eligible'
        ELSE 'Not Eligible'
    END AS eligibility_status
FROM employees;


-- 5. Display a custom message for each employee
SELECT
    employee_name,
    CASE
        WHEN salary >= 40000 THEN 'Good Salary'
        ELSE 'Salary Needs Improvement'
    END AS salary_message
FROM employees;
