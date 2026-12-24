-- SQL for Data Science
-- Working with SQL Views

USE company_db;

-- 1. Create a view containing basic employee details
CREATE OR REPLACE VIEW employee_details AS
SELECT
    employee_id,
    employee_name,
    department,
    city
FROM employees;


-- 2. Display records from the view
SELECT *
FROM employee_details;


-- 3. Create a view for employees earning above 35000
CREATE OR REPLACE VIEW high_salary_employees AS
SELECT
    employee_name,
    department,
    salary
FROM employees
WHERE salary > 35000;


-- 4. Display employees with higher salaries
SELECT *
FROM high_salary_employees;


-- 5. Create a view showing department salary statistics
CREATE OR REPLACE VIEW department_salary_summary AS
SELECT
    department,
    COUNT(*) AS total_employees,
    AVG(salary) AS average_salary,
    MAX(salary) AS highest_salary
FROM employees
GROUP BY department;


-- 6. Display department salary statistics
SELECT *
FROM department_salary_summary;


-- 7. Delete a view when it is no longer needed
-- Uncomment only if you want to remove this view.
-- DROP VIEW IF EXISTS employee_details;
