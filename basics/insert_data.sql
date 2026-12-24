-- SQL for Data Science - Inserting Data

USE company_db;

-- Inserting employee records
INSERT INTO employees
(employee_id, employee_name, age, department, salary, city)
VALUES
(1, 'Amit', 22, 'IT', 35000, 'Mumbai'),
(2, 'Rahul', 25, 'HR', 30000, 'Pune'),
(3, 'Priya', 23, 'Finance', 40000, 'Delhi'),
(4, 'Sneha', 24, 'IT', 45000, 'Mumbai'),
(5, 'Karan', 26, 'Finance', 50000, 'Pune');

-- Inserting department records
INSERT INTO departments
(department_id, department_name)
VALUES
(101, 'IT'),
(102, 'HR'),
(103, 'Finance');

-- Displaying employee records
SELECT * FROM employees;

-- Displaying department records
SELECT * FROM departments;
