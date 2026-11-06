# Week 10 - Python Basics
# Practice: Checking my Python version

# Importing sys so I can see which Python version is running.
import sys

# This prints the version of Python being used.
print(sys.version)

# This confirms that the interpreter is working.
print("Interpreter is working")

# Practice 2: Comments and Output

# I am practicing how to display messages using print().
# Comments help explain my code but do not run.

print("Welcome to Python!")
print("I am learning Python for cybersecurity.")

# Practice 3: Variables and Data Types

# A variable stores information that I can use later.
# Here, I am storing a username, age, and login status.

username = "Abby"
age = 22
is_logged_in = True

# Printing the information stored in my variables.
print("Username:", username)
print("Age:", age)
print("Logged in:", is_logged_in)

# type() tells me what kind of data each variable holds.
print(type(username))
print(type(age))
print(type(is_logged_in))


# Practice 4: User Input

# input() lets someone type information into the program.
# Python treats anything entered through input() as text.

# Asking the user to enter their username.
username = input("Enter username: ")

# Asking how many failed login attempts there were.
attempts = input("Failed attempts: ")

# type() shows what kind of data was entered.
# Even if I enter a number, input() treats it as text.
print(type(username))
print(type(attempts))

# Practice 5: Converting Text into Numbers

# input() normally treats everything as text.
# int() changes the text into a whole number.

# Asking for the number of failed login attempts.
failed_attempts = int(input("Enter failed login attempts: "))

# Printing the number entered.
print("Failed attempts:", failed_attempts)

# Checking the data type to make sure it is an integer.
print(type(failed_attempts))

# Practice 6: If and Else - Security Alerts

# This checks if a user has too many failed login attempts.
attempts = int(input("Failed attempts for security check: "))


# Practice 7: Understanding Indentation
# Python uses spaces to organize code.
# The indented lines belong to the if and else statements.
# Incorrect indentation can cause an error.
if attempts >= 3:
    print("Security alert")
else:
    print("No alert")

# Practice 8: Python Lists

# A list stores multiple values in one variable.
# This list contains three usernames.

usernames = ["Alice", "Bob", "Charlie"]

# Print all the usernames in the list.
print(usernames)

# Practice 9: Python Loops

# A loop goes through each username in our list.
# Instead of printing each name separately, Python does it for us.

for user in usernames:
    print(user)

    # Practice 10: Python Dictionaries

# A dictionary stores information using keys and values.
# This dictionary contains a username and failed login attempts.

account = {
    "username": "Alice",
    "failed_attempts": 3
}

# Print the username and number of failed attempts.
print(account["username"])
print(account["failed_attempts"])

# Practice 11: Lists of Dictionaries

# A list can hold multiple dictionaries.
# Each dictionary stores a username and failed login attempts.

accounts = [
    {"username": "Alice", "failed_attempts": 0},
    {"username": "Bob", "failed_attempts": 2},
    {"username": "Charlie", "failed_attempts": 3}
]

# Print the entire list of accounts.
print(accounts)

# Practice 12: Python Functions

# A function is a reusable set of instructions.
# This function checks the number of failed login attempts.

def check_login(attempts):
    if attempts >= 3:
        print("Security alert")
    else:
        print("No alert")

# Call the function to test it.
check_login(5)

# Practice 13: Date and Time

# Import datetime so Python can work with dates and times.
from datetime import datetime

# Get the current date and time.
current_time = datetime.now()

# Print the current date and time.
print("Current date and time:", current_time)
# Practice 14: Python Debugging

# Debugging means finding and fixing errors in code.
# One common error is forgetting the colon after an if statement.
# Another common error is incorrect indentation.

# This is the corrected version of the code.
failed_logins = 4

if failed_logins >= 3:
    print("Security alert")
else:
    print("No alert")