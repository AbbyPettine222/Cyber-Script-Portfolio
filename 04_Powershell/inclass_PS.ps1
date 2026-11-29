# PowerShell In-Class Activity
# Preparing for Lab 3
#
# The purpose of this activity is to use PowerShell
# to create folders, organize evidence files,
# and verify that the files are ready for investigation.


# --------------------------------------------------
# PART A: REVIEW THE POWERSHELL ENVIRONMENT
# --------------------------------------------------

# Question 5: Display the PowerShell version

# $PSVersionTable contains information about PowerShell.
# .PSVersion displays the installed version.
$PSVersionTable.PSVersion

# Answer: My PowerShell version is 7.6.6.
# The major version is 7.


# Question 6: Change location to Downloads

# Set-Location changes the current working directory.
Set-Location C:\Users\student\Downloads

# Answer: I changed my location to the Downloads folder.


# Question 7: List the extracted evidence files

# Get-ChildItem displays files and folders.
# -Recurse searches through all subfolders.
# -File displays only files, not folders.
Get-ChildItem C:\Users\student\Downloads\Lab_Files_PS -Recurse -File

# Answer: There are 12 evidence files.


# Question 8: Check case sensitivity

# Get-Location displays the current working directory.
# Run the same command using different capitalization.
Get-Location
get-location

# Answer: Both commands worked and showed the same folder.
# PowerShell commands are not case-sensitive.


# --------------------------------------------------
# PART B: CREATE THE EVIDENCE FOLDERS
# --------------------------------------------------

# Question 9: Create the main evidence folder

# New-Item creates a new file or folder.
# $HOME identifies the current user's home directory.
# -Path specifies where the folder will be created.
# -ItemType Directory specifies that the item is a folder.
# -Force allows the command to handle an existing directory.
New-Item -Path "$HOME\Desktop\PowerShell_Lab" -ItemType Directory -Force

# Test-Path checks whether the specified folder exists.
# It returns True if the folder is found.
Test-Path "$HOME\Desktop\PowerShell_Lab"

# Answer: I created the PowerShell_Lab folder on my Desktop.


# Question 10: Create six subfolders

# The list contains the six required folder names.
# The pipe sends each name to ForEach-Object.
# ForEach-Object repeats the command for each folder.
# $_ represents the current folder name.
"Documents", "Downloads", "Pictures", "Temps", "Backup", "Output" | ForEach-Object {
    New-Item -Path "$HOME\Desktop\PowerShell_Lab\$_" -ItemType Directory
}

# Answer: I created all six required folders.


# Question 11: List and count the subfolders

# -Directory displays only folders.
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Directory

# .Count returns the number of items found.
(Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Directory).Count

# Answer: There are 6 subfolders and 7 folders total
# when including the main PowerShell_Lab folder.


# --------------------------------------------------
# PART C: ORGANIZE THE EVIDENCE FILES
# --------------------------------------------------

# Question 12: Move the evidence files

# Move-Item transfers files from one location to another.
# -Destination specifies where the files will be moved.
# Commas allow multiple files to be included in one command.

# Move document files into Documents.
Move-Item "$HOME\Downloads\Lab_Files_PS\finance.xlsx", "$HOME\Downloads\Lab_Files_PS\meeting_notes.txt", "$HOME\Downloads\Lab_Files_PS\policy.docx" -Destination "$HOME\Desktop\PowerShell_Lab\Documents"

# Move the downloaded evidence into Downloads.
# Do not execute setup.exe or open the suspicious URL.
Move-Item "$HOME\Downloads\Lab_Files_PS\invoice.pdf", "$HOME\Downloads\Lab_Files_PS\setup.exe", "$HOME\Downloads\Lab_Files_PS\suspicious_link.url", "$HOME\Downloads\Lab_Files_PS\NetworkConnections.csv" -Destination "$HOME\Desktop\PowerShell_Lab\Downloads"

# Move image files into Pictures.
Move-Item "$HOME\Downloads\Lab_Files_PS\banner.jpg", "$HOME\Downloads\Lab_Files_PS\diagram.png" -Destination "$HOME\Desktop\PowerShell_Lab\Pictures"

# Move temporary files into Temps.
Move-Item "$HOME\Downloads\Lab_Files_PS\payload1.tmp", "$HOME\Downloads\Lab_Files_PS\payload2.tmp" -Destination "$HOME\Desktop\PowerShell_Lab\Temps"

# Move the backup document into Backup.
Move-Item "$HOME\Downloads\Lab_Files_PS\policy_backup.docx" -Destination "$HOME\Desktop\PowerShell_Lab\Backup"

# Answer: I moved all 12 evidence files into the correct folders.
# The Output folder remains empty for future reports.


# --------------------------------------------------
# PART D: VERIFY THE EVIDENCE DATASET
# --------------------------------------------------

# Question 13: Display all evidence files

# -Recurse searches the main folder and its subfolders.
# -File excludes folders from the results.
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File

# Answer: All 12 evidence files are in their correct folders.


# Question 14: Count the evidence files

# .Count returns the total number of files found.
(Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File).Count

# Answer: There are 12 evidence files.
# NetworkConnections.csv is included.
# The optional policy.txt and policy_backup.txt files
# are not included.


# Question 15: Find the policy files

# Where-Object filters the results based on a condition.
# $_.Name represents the name of the current file.
# -like compares the filename to a pattern.
# The * wildcard matches any additional characters.
# "policy*" finds filenames beginning with policy.
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File | Where-Object { $_.Name -like "policy*" }

# Answer: policy.docx is in Documents.
# policy_backup.docx is in Backup.
# The optional .txt versions are not present.


# Question 16: Verify the network connections file

# Locate the NetworkConnections.csv file.
Get-ChildItem "$HOME\Desktop\PowerShell_Lab\Downloads\NetworkConnections.csv"

# The code command opens the specified file in VS Code.
# This allows me to review the CSV as text.
code "$HOME\Desktop\PowerShell_Lab\Downloads\NetworkConnections.csv"

# Answer: The CSV file is in Downloads and opens in VS Code.


# --------------------------------------------------
# PART E: SAVE AND PREPARE FOR LAB 3
# --------------------------------------------------

# Question 17: Save the completed PowerShell script.

# This script is saved as inclass_PS.ps1.
# The evidence dataset is organized and ready for Lab 3.

# Important: Do not rerun the file-moving commands
# because the evidence files have already been moved.


# --------------------------------------------------
# WHAT I LEARNED
# --------------------------------------------------

# I learned how to use PowerShell to create folders,
# move files, and verify file locations.
#
# I also learned how variables, pipelines, loops,
# and filters can make file management more efficient.
#
# Organizing and verifying evidence is important in
# cybersecurity because investigators need to know
# where files are located before examining them.
