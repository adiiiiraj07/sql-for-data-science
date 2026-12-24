-- SQL for Data Science
-- Inserting Sample Records

USE company_db;

-- 1. Insert employee records
-- INSERT IGNORE prevents duplicate primary-key errors.
INSERT IGNORE INTO employees
(employee_id, employee_name, age, department, salary, city)
VALUES
(1, 'Amit', 22, 'IT', 35000, 'Mumbai'),
(2, 'Rahul', 25, 'HR', 30000, 'Pune'),
(3, 'Priya', 23, 'Finance', 40000, 'Delhi'),
(4, 'Sneha', 24, 'IT', 45000, 'Mumbai'),
(5, 'Karan', 26, 'Finance', 50000, 'Pune');


-- 2. Insert department records
INSERT IGNORE INTO departments
(department_id, department_name)
VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');


-- 3. Display all employee records
SELECT *
FROM employees;


-- 4. Display all department records
SELECT *
FROM departments;


-- 5. Count the inserted employee records
SELECT COUNT(*) AS total_employees
FROM employees;
