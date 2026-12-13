# SQLite Activities

## Activity 1: Equipment Database

In this activity, I practiced using SQLite to create a table
and keep track of equipment.

### Commands I Used

- `CREATE TABLE` - Creates a new table.
- `INTEGER PRIMARY KEY` - Gives each item a unique ID.
- `TEXT` - Stores words and text.
- `NOT NULL` - Requires a value.
- `INSERT INTO` - Adds new records.
- `NULL` - Means no value was entered.

### What I Did

I created an equipment table and added five records:

- Tablet borrowed by Daniel
- Laptop borrowed by Sofia
- Camera available
- Projector available
- Laptop borrowed by Maya

### What I Learned

I learned how to create a table, add information, and keep
track of which items were borrowed or available.

## Activity 2: Login Events

In this activity, I used SQLite to look at login records.

### Commands I Used

- `SELECT` - Shows information from a table.
- `*` - Selects all columns.
- `FROM` - Identifies which table to use.
- `LIMIT` - Limits how many records are shown.
- `COUNT` - Counts records.
- `AS` - Gives a column another name in the results.
- `GROUP BY` - Groups records with matching values.

### What I Did

- Displayed the first five records returned by the query.
- Counted the total number of login events.
- Grouped login events by their results.

### What I Learned

I learned how to view, count, and organize login records
without having to go through each record myself.

## SQLite Investigation

In this activity, I acted as a cybersecurity analyst and
used SQL to look for suspicious login activity.

### Commands I Used

- `WHERE` - Filters information.
- `AND` - Requires both conditions to be true.
- `ORDER BY` - Sorts the results.
- `DESC` - Sorts from highest to lowest.
- `SUM` - Adds numbers together.
- `CASE WHEN` - Checks if a condition is true.
- `HAVING` - Filters grouped results.

### What I Did

- Counted failed login attempts for each user.
- Reviewed Morgan's login activity.
- Reviewed Daniel's login activity.
- Looked at suspicious IP addresses.
- Identified users with failed and successful logins.

### My Findings

- Morgan had the highest number of failed login attempts,
  with 8 failures.
- Daniel had 5 failed login attempts.
- Daniel had failed login attempts followed by a successful
  login from the same IP address.
- These findings showed activity that may need further
  investigation.

### What I Learned

I learned how SQL can help cybersecurity analysts search
through login records and identify unusual activity.
I also learned that failed login attempts do not always
mean that an account has been compromised.

## Running the Scripts

The `activity2.sql` and `investigation.sql` scripts
require the `security_events.db` database included
in this folder. Open this database in SQLite before
running the scripts.

## Use of AI Statement

I used ChatGPT as an extra resource while finishing Lab 2.
I mainly used it to simplify instructions, resolve errors,
and explain steps when I faced challenges.

For the RegEx part, ChatGPT assisted me in understanding
patterns and spotting potential errors. For the SQLite part,
I used ChatGPT to fix commands that weren't working, clarify
steps like finding the right folder in Command Prompt to run
my SQL script, and review my findings.

I executed the tasks, ran the commands, and looked at the
results myself. ChatGPT was used to help troubleshoot,
clarify, and verify my work.
