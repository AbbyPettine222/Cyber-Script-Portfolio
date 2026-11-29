-- Activity 2: Login Events
-- This activity uses SQL to review login activity
-- and identify patterns in a database.


-- --------------------------------------------------
-- STEP 1: DISPLAY LOGIN RECORDS
-- --------------------------------------------------

-- SELECT retrieves information from a table.
-- The * symbol selects all columns.
-- FROM identifies which table to use.
-- LIMIT 5 displays only five records.

SELECT *
FROM login_events
LIMIT 5;


-- --------------------------------------------------
-- STEP 2: COUNT LOGIN EVENTS
-- --------------------------------------------------

-- COUNT(*) counts the total number of records.
-- AS gives the result column a descriptive name.

SELECT COUNT(*) AS total_events
FROM login_events;


-- --------------------------------------------------
-- STEP 3: GROUP LOGIN EVENTS BY RESULT
-- --------------------------------------------------

-- SELECT retrieves the login result.
-- COUNT(*) counts the records in each category.
-- GROUP BY organizes records with the same result.

SELECT result, COUNT(*) AS total
FROM login_events
GROUP BY result;


-- --------------------------------------------------
-- WHAT I LEARNED
-- --------------------------------------------------

-- I learned how to use SQL to retrieve, count,
-- and organize login records.
--
-- I also learned how GROUP BY can help identify
-- patterns in login activity.
--
-- These commands are useful in cybersecurity because
-- they help investigators review large amounts of data
-- and identify potentially suspicious activity.
