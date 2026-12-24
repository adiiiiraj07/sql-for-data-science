-- SQL for Data Science
-- Database Basics

-- 1. Create the database if it does not exist
CREATE DATABASE IF NOT EXISTS company_db;

-- 2. Select the database
USE company_db;

-- 3. Display all available databases
SHOW DATABASES;

-- 4. Display the selected database
SELECT DATABASE();

-- 5. Display all tables
SHOW TABLES;

-- 6. Display the structure of the employees table
DESCRIBE employees;

-- 7. Display the structure of the departments table
DESCRIBE departments;

-- 8. Delete the database only if intentionally required
-- DROP DATABASE company_db;
