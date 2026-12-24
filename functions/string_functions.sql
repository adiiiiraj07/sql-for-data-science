-- SQL for Data Science
-- String Functions

USE company_db;

-- 1. Convert employee names to uppercase
SELECT
    employee_name,
    UPPER(employee_name) AS uppercase_name
FROM employees;

-- 2. Convert employee names to lowercase
SELECT
    employee_name,
    LOWER(employee_name) AS lowercase_name
FROM employees;

-- 3. Count the number of characters in each name
SELECT
    employee_name,
    CHAR_LENGTH(employee_name) AS character_count
FROM employees;

-- 4. Count the number of bytes used by each name
SELECT
    employee_name,
    LENGTH(employee_name) AS byte_count
FROM employees;

-- 5. Remove unnecessary spaces from text
SELECT TRIM('   Data Science   ') AS cleaned_text;

-- 6. Replace Mumbai with Pune in the displayed city value
SELECT
    employee_name,
    city,
    REPLACE(city, 'Mumbai', 'Pune') AS updated_city
FROM employees;

-- 7. Combine employee name and department
SELECT
    CONCAT(employee_name, ' works in ', department) AS employee_details
FROM employees;

-- 8. Combine multiple columns using a separator
SELECT
    CONCAT_WS(' | ', employee_name, department, city) AS employee_information
FROM employees;

-- 9. Extract the first three characters of each name
SELECT
    employee_name,
    LEFT(employee_name, 3) AS short_name
FROM employees;

-- 10. Extract part of a text value
SELECT SUBSTRING('Data Science', 1, 4) AS extracted_text;

-- 11. Find the position of the letter 'a' in each employee name
-- Returns 0 when the letter is not found.
SELECT
    employee_name,
    LOCATE('a', employee_name) AS letter_position
FROM employees;
