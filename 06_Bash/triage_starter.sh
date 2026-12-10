
#!/bin/bash

# CYGR 502 - Lab 5: Bash in VS Code
# The purpose of this script is to collect system information
# and look for suspicious login attempts.
# I also want to see how the same script works in
# two different operating environments.


# --------------------------------------------------
# SYSTEM TRIAGE REPORT
# --------------------------------------------------

# I want to give my report a title.
echo "System Triage Report"

# First, I want to collect the current date and time
# so I know when the report was created.
echo "Date:"
date


# --------------------------------------------------
# DISK USAGE
# --------------------------------------------------

# I want to see how much disk space is used and available.
# The -h makes the storage information easier to read.
echo "Disk Usage:"
df -h


# --------------------------------------------------
# LOGGED-IN USERS
# --------------------------------------------------

# Next, I want to check which users are currently logged in.
# This can help me understand who has an active session.
echo "Logged in users:"
who


# --------------------------------------------------
# KERNEL INFORMATION
# --------------------------------------------------

# I want to collect more information about my system.
# The -a displays all available system information
# that the uname command can provide.
echo "Kernel information:"
uname -a


# --------------------------------------------------
# RECENT AUTHENTICATION FAILURES
# --------------------------------------------------

# I want to check for recent failed login attempts.
# The grep command searches auth.log for "Failed password".
# The pipe sends those results to the tail command.
# The tail command limits my results to the last 10 matches.
echo "Recent authentication failures (if auth.log is present):"
grep "Failed password" auth.log | tail -n 10


# --------------------------------------------------
# ADDITIONAL COMMANDS I USED IN VS CODE
# --------------------------------------------------

# I used pwd to check which folder I was working in.
# I used ls to make sure all my required files were there.

# I used cd 06_Bash to move into my Bash folder.

# I used cat to look at my script before editing it.
# cat triage_starter.sh

# Before running my script, I needed to make it executable.
# chmod +x triage_starter.sh

# I checked the permissions to make sure it could run.
# ls -l triage_starter.sh

# I ran my script to see what information it collected.
# ./triage_starter.sh

# Instead of only viewing my results in the terminal,
# I wanted to save them in a text file.
# The > symbol redirects the output into a file.
# ./triage_starter.sh > report_vscode.txt

# I also wanted to include the date and time in my filename.
# This makes it easier to keep track of different reports.
# ./triage_starter.sh > "report_$(date +%Y-%m-%d_%H-%M-%S)_vscode.txt"

# The $() allows me to use the output of the date command
# as part of my filename.


# --------------------------------------------------
# ADDITIONAL COMMANDS I USED IN KALI LINUX
# --------------------------------------------------

# I moved into my Downloads folder to find my lab files.
# cd ~/Downloads

# I extracted the ZIP file into a new folder.
# unzip bash_practical_lab_package.zip -d bash_practical_labs

# I moved into the folder containing my extracted files.
# cd bash_practical_labs

# Unlike VS Code, I used Nano to edit my script.
# nano triage_starter.sh

# I used Ctrl + O to save and Ctrl + X to exit Nano.

# I saved my results from Kali into a text file.
# ./triage_starter.sh > Week14_report.txt

# I also created a timestamped report in Kali.
# Intended command:
# ./triage_starter.sh > "report_$(date +%Y-%m-%d_%H-%M-%S)_kali.txt"

# I used Thunar to open my folder in the Linux GUI.
# thunar .


# --------------------------------------------------
# TROUBLESHOOTING NOTES
# --------------------------------------------------

# Problem 1: Missing files in Kali
# When I first opened Kali, my Downloads folder was empty.
# I realized I had not downloaded the required lab files.
# Once I downloaded and extracted them, I was able to continue.

# Problem 2: Editing in Nano
# I had trouble moving my cursor because I accidentally
# entered Insert File mode.
# I used Ctrl + X and Ctrl + C to return to my script.

# Problem 3: Capitalization
# I originally typed Password with a capital P.
# I changed it to lowercase because grep is case-sensitive.

# Problem 4: Checking permissions
# I accidentally typed the number 1 instead of lowercase l.
# I corrected this by using ls -l triage_starter.sh.

# Problem 5: Naming my report
# I made a mistake when typing the timestamped filename.
# I corrected the file extension so I could open my report.


# --------------------------------------------------
# TESTING AND REFLECTION NOTES
# --------------------------------------------------

# I tested my script in VS Code using Git Bash
# and also in Kali Linux.

# In Git Bash, my disk usage was at 85%.
# In Kali, the main filesystem was at 51%.
# This showed me that each environment has its own storage.

# I noticed that Git Bash did not display any logged-in users.
# However, Kali displayed four login sessions.

# The kernel information was also different.
# Git Bash displayed MINGW64 because I was using Windows,
# while Kali displayed Linux kernel information.

# Both environments found the same three failed login attempts
# because I was working with the same provided auth.log file.

# I learned that just because a command produces different
# results does not necessarily mean the script is broken.

# As a cybersecurity analyst, I would need to understand
# the environment I am working in before deciding
# whether something is wrong.

# Overall, this lab helped me understand how Bash can
# automate the process of collecting system information
# across different operating environments.
