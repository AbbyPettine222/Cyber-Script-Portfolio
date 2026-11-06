# CYGR 502: Python Basics In-Class Activity

# Import the fictional login records.
from login_data import login_records

# Go through each account.
for record in login_records:

    # Get the username and failed attempts.
    username = record["username"]
    attempts = record["failed_attempts"]

    # Check for 5 or more failed attempts.
    if attempts >= 5:
        print("SECURITY ALERT:", username)
    else:
        print("No security alert:", username)


# Reflection Questions

# 1. What is the difference between a list and a dictionary?
# A list stores multiple items together, while a dictionary
# stores information using keys and values.

# 2. Why does Charlie get an alert at 3 but not at 5?
# Charlie has 3 failed login attempts.
# When the threshold is 3, he gets an alert.
# When the threshold changes to 5, he does not
# get an alert because 3 is less than 5.

# 3. Why is using a loop more efficient?
# A loop lets Python check multiple accounts automatically.
# Instead of writing the same code for every username,
# the loop goes through each account and checks it for us.
# This saves time and makes the code easier to manage.