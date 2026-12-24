-- SQL for Data Science
-- Updating and Deleting Records

USE company_db;

-- 1. Display all employee records
SELECT * FROM employees;

-- 2. Update the salary of employee with ID 1
UPDATE employees
SET salary = 38000
WHERE employee_id = 1;

-- 3. Change the city of employee with ID 2
UPDATE employees
SET city = 'Mumbai'
WHERE employee_id = 2;

-- 4. Update the department of employee with ID 5
UPDATE employees
SET department = 'HR'
WHERE employee_id = 5;

-- 5. Increase salaries by 10% for IT employees
UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT';

-- 6. Display records after updating
SELECT * FROM employees;

-- 7. Delete an employee using their ID
-- This permanently removes the matching record.
-- Uncomment only when you want to test deletion.
-- DELETE FROM employees
-- WHERE employee_id = 5;

-- 8. Display records after deletion
SELECT * FROM employees;

-- 9. Delete employees from a particular city
-- Uncomment only when you want to test this operation.
-- DELETE FROM employees
-- WHERE city = 'Pune';

-- 10. Display the remaining employee records
SELECT * FROM employees;
