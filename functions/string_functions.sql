-- SQL for Data Science
-- Working with String Functions

USE company_db;

-- 1. Convert employee names to uppercase
SELECT UPPER(employee_name) AS uppercase_name
FROM employees;

-- 2. Convert employee names to lowercase
SELECT LOWER(employee_name) AS lowercase_name
FROM employees;

-- 3. Find the length of each employee name
SELECT employee_name, LENGTH(employee_name) AS name_length
FROM employees;

-- 4. Extract the first three characters of employee names
SELECT employee_name, LEFT(employee_name, 3) AS short_name
FROM employees;

-- 5. Remove extra spaces from text
SELECT TRIM('   Data Science   ') AS cleaned_text;

-- 6. Replace Mumbai with Pune in city names
SELECT employee_name,
       REPLACE(city, 'Mumbai', 'Pune') AS updated_city
FROM employees;

-- 7. Combine employee name and department
SELECT CONCAT(employee_name, ' - ', department) AS employee_details
FROM employees;

-- 8. Extract part of a string
SELECT SUBSTRING('Data Science', 1, 4) AS extracted_text
;
