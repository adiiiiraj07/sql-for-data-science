-- SQL for Data Science
-- Date and Time Functions

USE company_db;

-- 1. Display the current date
SELECT CURDATE() AS current_date;

-- 2. Display the current time
SELECT CURRENT_TIME() AS current_time;

-- 3. Display the current date and time
SELECT NOW() AS current_datetime;

-- 4. Extract the current year
SELECT YEAR(CURDATE()) AS current_year;

-- 5. Extract the current month number
SELECT MONTH(CURDATE()) AS current_month;

-- 6. Extract the current day
SELECT DAY(CURDATE()) AS current_day;

-- 7. Display the current month name
SELECT MONTHNAME(CURDATE()) AS month_name;

-- 8. Display the current weekday name
SELECT DAYNAME(CURDATE()) AS weekday_name;

-- 9. Add 30 days to the current date
SELECT
    DATE_ADD(CURDATE(), INTERVAL 30 DAY) AS date_after_30_days;

-- 10. Subtract 10 days from the current date
SELECT
    DATE_SUB(CURDATE(), INTERVAL 10 DAY) AS date_before_10_days;

-- 11. Calculate the number of days between two dates
SELECT
    DATEDIFF('2026-12-31', '2026-12-01') AS total_days;

-- 12. Display the date in a custom format
SELECT
    DATE_FORMAT(CURDATE(), '%d-%m-%Y') AS formatted_date;

-- 13. Find the last day of the current month
SELECT
    LAST_DAY(CURDATE()) AS month_end_date;

-- 14. Convert text into a date value
SELECT
    STR_TO_DATE('25-12-2026', '%d-%m-%Y') AS converted_date;
