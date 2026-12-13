
# CYGR 502 - Lab 4: Python Log Triage
# This script checks fictional login records to find
# accounts that may need a security review.


# Import re to search for patterns in text.
import re

# Import sqlite3 to save and review login results in a database.
import sqlite3


# --------------------------------------------------
# PART A: READ AND EXTRACT LOGIN RECORDS
# --------------------------------------------------

# Create a RegEx pattern to find usernames and failed attempts.
# r tells Python to read the backslashes as written.
# user= looks for the username field.
# [A-Za-z]+ looks for one or more letters.
# \s+ looks for spaces between the fields.
# failed= looks for the failed login field.
# \d+ looks for one or more numbers.
# Parentheses save the username and number separately.
pattern = r"user=([A-Za-z]+)\s+failed=(\d+)"


# --------------------------------------------------
# PART B: CHECK FAILED LOGIN ATTEMPTS
# --------------------------------------------------

# Set the number of failed attempts needed for an alert.
# The original threshold is 3.
threshold = 3

# Start counting valid records and alerts at zero.
valid_count = 0
alert_count = 0


# --------------------------------------------------
# PART C: CREATE THE SQLITE DATABASE
# --------------------------------------------------

# connect() opens the database or creates it if needed.
# The database file will be called login_review.db.
connection = sqlite3.connect("login_review.db")

# cursor() lets Python send SQL commands to the database.
cursor = connection.cursor()

# Remove the old results table if it exists.
# This prevents duplicate records when running the script again.
cursor.execute("DROP TABLE IF EXISTS login_results")

# Create a new table to store the login results.
# TEXT stores words and INTEGER stores whole numbers.
cursor.execute("""
    CREATE TABLE login_results (
        username TEXT,
        failed_attempts INTEGER,
        status TEXT
    )
""")


# --------------------------------------------------
# PARTS A, B, AND C: PROCESS THE LOGIN RECORDS
# --------------------------------------------------

# Open the security log in reading mode ("r").
# UTF-8 tells Python how to read the text.
# with automatically closes the file when finished.
with open("security_log.txt", "r", encoding="utf-8") as file:

    # Use a loop to read each line in the file.
    for line in file:

        # Search the current line for our RegEx pattern.
        match = re.search(pattern, line)

        # If a match is found, collect the information.
        if match:

            # group(1) gets the username.
            username = match.group(1)

            # group(2) gets the failed attempts.
            # int() changes the text into a whole number.
            failed_attempts = int(match.group(2))

            # Add 1 to the number of valid records.
            valid_count += 1

            # Check if failed attempts meet the threshold.
            # >= means greater than or equal to.
            if failed_attempts >= threshold:

                # Mark the account for security review.
                status = "ALERT"

                # Add 1 to the number of alerts.
                alert_count += 1

            # If attempts are below the threshold, no alert is needed.
            else:
                status = "NO ALERT"

            # Display the username, failed attempts, and status.
            print(username, failed_attempts, status)

            # Save each valid record in the database.
            # INSERT INTO adds a new record to the table.
            # The ? symbols are placeholders for our values.
            # This keeps the SQL command separate from the data.
            cursor.execute("""
                INSERT INTO login_results
                (username, failed_attempts, status)
                VALUES (?, ?, ?)
            """, (username, failed_attempts, status))

        # If the line does not match, skip the record.
        else:
            print("Skipped malformed record")


# --------------------------------------------------
# PART B: DISPLAY THE TOTALS
# --------------------------------------------------

# Print the total number of valid records.
print("Valid records:", valid_count)

# Print the total number of alerts.
print("Total alerts:", alert_count)


# --------------------------------------------------
# PART C: SAVE AND CLOSE THE DATABASE
# --------------------------------------------------

# commit() saves the changes made to the database.
connection.commit()

# close() closes the database connection.
connection.close()

# Display a message confirming the database was saved.
print("Login results saved to login_review.db")


# --------------------------------------------------
# PART D: REVIEW THE DATABASE ALERTS
# --------------------------------------------------

# Open the database again to check the saved records.
connection = sqlite3.connect("login_review.db")

# Create a cursor to run SQL commands.
cursor = connection.cursor()

# SELECT gets information from the database.
# WHERE only shows accounts marked ALERT.
cursor.execute("""
    SELECT username, failed_attempts, status
    FROM login_results
    WHERE status = 'ALERT'
""")

# fetchall() collects all matching records.
alerts = cursor.fetchall()

# Display the accounts that need a security review.
print("Accounts needing security review:")

# Print each alert found in the database.
for alert in alerts:
    print(alert)

# Close the database after reviewing the results.
connection.close()


# --------------------------------------------------
# PART D: THRESHOLD TESTING NOTES
# --------------------------------------------------

# Test 1: I used a threshold of 3 failed login attempts.
# The script found 7 valid records and 4 alerts.
# The alerts were Charlie, Mary, David, and Eve.
#
# Test 2: I changed the threshold to 5 failed login attempts.
# The script found 7 valid records and 2 alerts.
# The alerts were Mary and David.
#
# Increasing the threshold reduced the number of alerts
# because fewer accounts met the higher requirement.
#
# I changed the threshold back to 3 for the final script.



# --------------------------------------------------
# TROUBLESHOOTING NOTES
# --------------------------------------------------

# Problem 1: I had an indentation error after adding the counter.
# Cause: Some lines were not lined up under if match.
# Fix: I adjusted the spacing so the code was inside
# the correct if/else section.

# Problem 2: My database code was originally in the wrong place.
# Cause: I added the INSERT command outside the login record loop.
# Fix: I moved the database setup before the loop and placed
# the INSERT command inside the loop to save each valid record.
