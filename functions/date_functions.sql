-- SQL for Data Science
-- Working with Date Functions

USE company_db;

-- 1. Display the current date
SELECT CURDATE() AS current_date;

-- 2. Display the current date and time
SELECT NOW() AS current_datetime;

-- 3. Extract the current year
SELECT YEAR(CURDATE()) AS current_year;

-- 4. Extract the current month
SELECT MONTH(CURDATE()) AS current_month;

-- 5. Extract the current day
SELECT DAY(CURDATE()) AS current_day;

-- 6. Display the current month name
SELECT MONTHNAME(CURDATE()) AS month_name;

-- 7. Display the current weekday name
SELECT DAYNAME(CURDATE()) AS weekday_name;

-- 8. Add 30 days to the current date
SELECT DATE_ADD(CURDATE(), INTERVAL 30 DAY) AS future_date;

-- 9. Subtract 7 days from the current date
SELECT DATE_SUB(CURDATE(), INTERVAL 7 DAY) AS previous_date;

-- 10. Calculate the difference between two dates
SELECT DATEDIFF('2026-12-31', '2026-12-01') AS days_difference;
