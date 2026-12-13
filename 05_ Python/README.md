# Python Activities and Lab 4

## Python Basics

In this activity, I practiced writing and running Python code in VS Code.

### What I Practiced

- `print()` - Displays information.
- `input()` - Allows a user to enter information.
- `int()` - Changes text into a whole number.
- `type()` - Shows the type of data being used.
- Variables - Store information.
- Lists - Store multiple items.
- Dictionaries - Store information using keys and values.
- `if` and `else` - Check conditions.
- Loops - Repeat instructions.
- Functions - Allow code to be reused.

### What I Learned

I learned how to write basic Python code, store information,
check conditions, and fix errors in my code.

## In-Class Activity: Login Checker

In this activity, I used fictional login records to check
which users had too many failed login attempts.

### What I Did

- Imported login records from `login_data.py`.
- Used a loop to check each account.
- Tested different alert thresholds.
- Displayed security alerts.

### What I Learned

I learned how loops save time by checking multiple accounts
instead of checking each account separately.

## Lab 4: Python Log Triage

In this lab, I acted as a cybersecurity analyst and used
Python to review login records and identify accounts that
may need further investigation.

### Commands and Symbols I Used

- `import re` - Allows Python to use regular expressions.
- `import sqlite3` - Allows Python to work with SQLite.
- `re.search()` - Searches for a pattern in text.
- `[A-Za-z]+` - Matches one or more letters.
- `\d+` - Matches one or more digits.
- `\s+` - Matches one or more whitespace characters.
- `>=` - Means greater than or equal to.
- `group()` - Gets information from a RegEx match.
- `connect()` - Opens or creates a database.
- `execute()` - Runs SQL commands.
- `commit()` - Saves changes to the database.
- `close()` - Closes the database connection.

### What I Did

- Read login records from a text file.
- Used RegEx to find usernames and failed login attempts.
- Checked failed attempts against a threshold.
- Skipped records that did not match the pattern.
- Saved my results into a SQLite database.
- Reviewed accounts that received security alerts.

### My Results

Threshold of 3:
- 7 valid records
- 4 alerts
- Charlie, Mary, David, and Eve

Threshold of 5:
- 7 valid records
- 2 alerts
- Mary and David

I changed the threshold back to 3 for my final script.

### Troubleshooting

- Fixed indentation errors.
- Moved my database commands into the correct sections.
- Checked my results using both thresholds.

### What I Learned

I learned how Python, RegEx, and SQLite can work together
to review login records. I also learned that changing the
threshold affects how many security alerts are displayed.
Using Python made it easier to check multiple accounts
without having to review each one myself.

## Running the Scripts

The `login_checker.py` script requires `login_data.py`.

The `log_triage.py` script requires `security_log.txt`
in the current working folder.

The script creates the `login_review.db` database when
it runs.

## Use of AI Statement

For this lab, I used ChatGPT to assist me with the assignment.
I requested a clear explanation of the instructions and help
with writing and fixing parts of my Python code. For instance,
I requested ChatGPT to clarify how re.search() utilizes a
RegEx pattern to recognize usernames and unsuccessful login
attempts. I also asked for comments throughout my script to
help me understand the purpose of different commands better.

I finished the hands-on part of the lab on my own using VS
Code. This involved making my files, inputting and modifying
the code, executing the program, fixing errors, and checking
both alert thresholds. I looked over the results and took
screenshots to keep a record of my testing. ChatGPT was a
helpful tool as I used the ideas we learned in class.
