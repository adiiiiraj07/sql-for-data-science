-- SQL for Data Science
-- Updating and Deleting Records

USE company_db;


-- ==========================================
-- 1. VIEW EXISTING RECORDS
-- ==========================================

SELECT * FROM employees;


-- ==========================================
-- 2. UPDATE EMPLOYEE INFORMATION
-- ==========================================

-- Update the salary of employee ID 1
UPDATE employees
SET salary = 38000
WHERE employee_id = 1;

-- Change the city of employee ID 2
UPDATE employees
SET city = 'Mumbai'
WHERE employee_id = 2;

-- Change the department of employee ID 5
UPDATE employees
SET department = 'HR'
WHERE employee_id = 5;


-- ==========================================
-- 3. UPDATE MULTIPLE RECORDS
-- ==========================================

-- Increase the salary of all IT employees by 10%
UPDATE employees
SET salary = salary * 1.10
WHERE department = 'IT';


-- ==========================================
-- 4. CHECK UPDATED RECORDS
-- ==========================================

SELECT * FROM employees;


-- ==========================================
-- 5. DELETE A SPECIFIC RECORD
-- ==========================================

-- Preview the employee before deleting
SELECT *
FROM employees
WHERE employee_id = 5;

-- Uncomment to permanently delete employee ID 5
-- DELETE FROM employees
-- WHERE employee_id = 5;


-- ==========================================
-- 6. DELETE RECORDS USING A CONDITION
-- ==========================================

-- Preview employees from Pune
SELECT *
FROM employees
WHERE city = 'Pune';

-- Uncomment to delete employees from Pune
-- DELETE FROM employees
-- WHERE city = 'Pune';


-- ==========================================
-- 7. FINAL DATABASE CHECK
-- ==========================================

SELECT COUNT(*) AS remaining_employees
FROM employees;

SELECT * FROM employees;
