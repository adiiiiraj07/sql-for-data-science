-- SQL for Data Science - Filtering Data

USE company_db;

-- 1. Employees earning more than 35000
SELECT * FROM employees
WHERE salary > 35000;

-- 2. Employees from Mumbai
SELECT * FROM employees
WHERE city = 'Mumbai';

-- 3. Employees earning between 30000 and 45000
SELECT * FROM employees
WHERE salary BETWEEN 30000 AND 45000;

-- 4. Employees working in IT or HR
SELECT * FROM employees
WHERE department IN ('IT', 'HR');

-- 5. Employees not working in IT
SELECT * FROM employees
WHERE department != 'IT';

-- 6. Employees whose names start with A
SELECT * FROM employees
WHERE employee_name LIKE 'A%';

-- 7. Employees older than 22 and earning above 30000
SELECT * FROM employees
WHERE age > 22 AND salary > 30000;

-- 8. Employees from Mumbai or Pune
SELECT * FROM employees
WHERE city = 'Mumbai' OR city = 'Pune';

-- 9. Employees whose salary is not between 30000 and 45000
SELECT * FROM employees
WHERE salary NOT BETWEEN 30000 AND 45000;
