-- SQLite Investigation: Login Activity
-- This investigation uses SQL to review login records,
-- identify suspicious patterns, and examine user activity.


-- --------------------------------------------------
-- STEP 1: COUNT FAILED LOGIN ATTEMPTS BY USER
-- --------------------------------------------------

-- SELECT retrieves the username.
-- COUNT(*) counts the number of failed login records.
-- AS gives the result column a descriptive name.
-- WHERE filters the records to include failed logins.
-- GROUP BY groups the records by username.
-- ORDER BY organizes the results.
-- DESC displays the highest numbers first.

SELECT username, COUNT(*) AS failed_attempts
FROM login_events
WHERE result = 'Failed'
GROUP BY username
ORDER BY failed_attempts DESC;


-- --------------------------------------------------
-- STEP 2: INVESTIGATE MORGAN'S FAILED LOGINS
-- --------------------------------------------------

-- SELECT * retrieves all columns from the table.
-- WHERE filters the records to Morgan's account.
-- AND requires both conditions to be true.
-- ORDER BY login_time displays events in chronological order.

SELECT *
FROM login_events
WHERE username = 'morgan'
AND result = 'Failed'
ORDER BY login_time;


-- --------------------------------------------------
-- STEP 3: INVESTIGATE MORGAN'S SUSPICIOUS IP ADDRESS
-- --------------------------------------------------

-- source_ip identifies the IP address associated
-- with each login attempt.
-- This query checks all activity from the specified IP
-- to determine whether other accounts were affected.

SELECT *
FROM login_events
WHERE source_ip = '203.0.113.88'
ORDER BY login_time;


-- --------------------------------------------------
-- STEP 4: CHECK MORGAN'S SUCCESSFUL LOGINS
-- --------------------------------------------------

-- Filter Morgan's records to display successful logins.
-- This helps determine whether any login attempts
-- successfully accessed the account.

SELECT *
FROM login_events
WHERE username = 'morgan'
AND result = 'Success'
ORDER BY login_time;


-- --------------------------------------------------
-- STEP 5: INVESTIGATE DANIEL'S LOGIN ACTIVITY
-- --------------------------------------------------

-- Retrieve all login records associated with Daniel.
-- Reviewing both failed and successful attempts
-- helps identify patterns in the account's activity.

SELECT *
FROM login_events
WHERE username = 'daniel'
ORDER BY login_time;


-- --------------------------------------------------
-- STEP 6: INVESTIGATE DANIEL'S SUSPICIOUS IP ADDRESS
-- --------------------------------------------------

-- Filter the records using the IP address associated
-- with Daniel's suspicious login activity.
-- Display the records in chronological order.

SELECT *
FROM login_events
WHERE source_ip = '198.51.100.24'
ORDER BY login_time;


-- --------------------------------------------------
-- STEP 7: IDENTIFY USERS WITH FAILED AND SUCCESSFUL LOGINS
-- --------------------------------------------------

-- CASE WHEN checks whether a record meets a condition.
-- THEN 1 assigns a value of 1 when the condition is true.
-- ELSE 0 assigns a value of 0 when it is false.
-- SUM adds these values to calculate the totals.
-- GROUP BY organizes the results by username.
-- HAVING filters the grouped results.
-- Both totals must be greater than zero.

SELECT username,
    SUM(CASE WHEN result = 'Failed'
        THEN 1 ELSE 0 END) AS failed_attempts,
    SUM(CASE WHEN result = 'Success'
        THEN 1 ELSE 0 END) AS successful_attempts
FROM login_events
GROUP BY username
HAVING failed_attempts > 0
AND successful_attempts > 0;


-- --------------------------------------------------
-- INVESTIGATION FINDINGS
-- --------------------------------------------------

-- Morgan had the highest number of failed login attempts,
-- with a total of 8 failures.

-- Several of Morgan's failed login attempts came from
-- IP address 203.0.113.88 using an unknown device.

-- Daniel had a total of 5 failed login attempts.

-- Daniel also had repeated failed login attempts followed
-- by a successful login from IP address 198.51.100.24.

-- These patterns may require further investigation.
-- Failed login attempts alone do not prove that an
-- account was compromised.


-- --------------------------------------------------
-- WHAT I LEARNED
-- --------------------------------------------------

-- I learned how to use SQL to investigate login activity
-- and identify potentially suspicious patterns.
--
-- I learned how WHERE and AND can narrow search results
-- to specific usernames, IP addresses, and login results.
--
-- GROUP BY, COUNT, and SUM helped me organize and compare
-- large amounts of login information.
--
-- I also learned how repeated failed attempts followed
-- by a successful login may indicate suspicious activity
-- that requires further investigation.
