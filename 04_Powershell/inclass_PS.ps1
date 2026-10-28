#Powershell In-Class Activity
#Preparing for Lab 3 


#Question 5
#Display the Powershell vertsion
$PSVersionTable.PSVersion
#Answer : My powershell version is 7.6.6
#The major version is 7.

#Question 6 
#Change location to downloads
Set-Location C:\Users\student\Downloads
# Answer: I changed my location to the Downloads folder.

# Question 7
# List the extracted evidence files
Get-ChildItem C:\Users\student\Downloads\Lab_Files_PS -Recurse -File
# Answer: There are 12 evidence files.

# Question 8
Get-Location
get-location
# Answer: Both commands worked and showed the same folder.
# PowerShell commands are not case-sensitive.

# Question 9
# Create the PowerShell_Lab folder on my Desktop
New-Item -Path "$HOME\Desktop\PowerShell_Lab" -ItemType Directory -Force
# Verify the folder exists
Test-Path "$HOME\Desktop\PowerShell_Lab"
# Answer: I created the PowerShell_Lab folder on my Desktop.

# Question 10
# Create six folders inside PowerShell_Lab
"Documents", "Downloads", "Pictures", "Temps", "Backup", "Output" | ForEach-Object {
    New-Item -Path "$HOME\Desktop\PowerShell_Lab\$_" -ItemType Directory
}
# Answer: I created all six required folders.

# Question 11
# List the six subfolders
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Directory
# Count the subfolders
(Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Directory).Count
# Answer: 6 subfolders, 7 folders total including PowerShell_Lab.

# Question 12
# Part C - Organize the evidence files
# Move files into Documents
Move-Item "$HOME\Downloads\Lab_Files_PS\finance.xlsx", "$HOME\Downloads\Lab_Files_PS\meeting_notes.txt", "$HOME\Downloads\Lab_Files_PS\policy.docx" -Destination "$HOME\Desktop\PowerShell_Lab\Documents"

# Move files into Downloads
Move-Item "$HOME\Downloads\Lab_Files_PS\invoice.pdf", "$HOME\Downloads\Lab_Files_PS\setup.exe", "$HOME\Downloads\Lab_Files_PS\suspicious_link.url", "$HOME\Downloads\Lab_Files_PS\NetworkConnections.csv" -Destination "$HOME\Desktop\PowerShell_Lab\Downloads"

# Move files into Pictures
Move-Item "$HOME\Downloads\Lab_Files_PS\banner.jpg", "$HOME\Downloads\Lab_Files_PS\diagram.png" -Destination "$HOME\Desktop\PowerShell_Lab\Pictures"

# Move files into Temps
Move-Item "$HOME\Downloads\Lab_Files_PS\payload1.tmp", "$HOME\Downloads\Lab_Files_PS\payload2.tmp" -Destination "$HOME\Desktop\PowerShell_Lab\Temps"

# Move file into Backup
Move-Item "$HOME\Downloads\Lab_Files_PS\policy_backup.docx" -Destination "$HOME\Desktop\PowerShell_Lab\Backup"
# Answer: I moved all 12 evidence files into the correct folders.
# The Output folder is empty for future reports.

# Question 13
# Show all files inside PowerShell_Lab and its subfolders
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File
# Answer: All 12 evidence files are in their correct folders.


# Question 14
# Count all evidence files
(Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File).Count
# Answer: There are 12 vidence files.
# NetworkConnections.csv is included.
# The optional policy.txt and policy_backup.txt files are not included.

# Question 15
# Find the policy files
Get-ChildItem "$HOME\Desktop\PowerShell_Lab" -Recurse -File | Where-Object { $_.Name -like "policy*" }
# Answer: policy.docx is in Documents.
# policy_backup.docx is in Backup.
# The optional .txt versions are not present.

# Question 16
# Check the NetworkConnections.csv file
Get-ChildItem "$HOME\Desktop\PowerShell_Lab\Downloads\NetworkConnections.csv"

# Open the file in VS Code
code "$HOME\Desktop\PowerShell_Lab\Downloads\NetworkConnections.csv"
# Answer: The CSV file is in Downloads and opens in VS Code.
