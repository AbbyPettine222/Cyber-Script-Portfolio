
# Lab 3 - PowerShell Cybersecurity Investigation
# Name: Abby Pettine
# Course: CYGR 520

# --------------------------------------------------
# SETUP: Lab Folder
# --------------------------------------------------

# Set the location of the lab folder.
$LabPath = "C:\Users\student\Desktop\Lab3_PowerShell"

# The lab files were already extracted and organized.
# The original evidence should not be changed.
# Generated reports will be saved in the Output folder.

# Make sure the Output folder exists.
New-Item -Path "$LabPath\Output" -ItemType Directory -Force |
Out-Null

# --------------------------------------------------
# Question 1: Find Recently Modified Files
# --------------------------------------------------

Write-Output "`nQuestion 1: Recently Modified Files"

# Get-ChildItem searches the lab folder and subfolders.
# Where-Object checks the file modification dates.
# LastWriteTime shows when a file was last modified.
# Select-Object displays the name, path, and date.

# Search within seven days of October 15, 2026.
$StartDate = Get-Date "2026-10-15"
$EndDate = $StartDate.AddDays(7)

# Exclude generated reports and the lab script.
# This keeps our own work separate from the evidence.

$RecentFiles = Get-ChildItem -Path $LabPath -File -Recurse |
Where-Object {
    $_.FullName -notlike "$LabPath\Output\*" -and
    $_.Name -ne "Lab3_Pettine.ps1" -and
    $_.LastWriteTime -ge $StartDate -and
    $_.LastWriteTime -lt $EndDate
} |
Select-Object Name, FullName, LastWriteTime

# Display the results.
$RecentFiles | Format-List

# Explain if no files match.
if (-not $RecentFiles) {
    Write-Output "No files matched the incident date window."
}

# Findings:
# I searched for files modified during the seven-day
# period beginning October 15, 2026.
# LastWriteTime shows when a file was last modified.
# An empty result does not mean the script failed.
# The sample files may have different timestamps.
# A modification date alone cannot prove ransomware.

# --------------------------------------------------
# 
# --------------------------------------------------
# Question 2: Export and Verify CSV Results
# --------------------------------------------------

Write-Output "`nQuestion 2: Export Recently Modified Files"

# Export-Csv saves the results in a CSV file.
# -NoTypeInformation removes extra PowerShell information.
# Import-Csv reads the saved file to verify its contents.

$CSVPath = "$LabPath\Output\modified_files.csv"

# Save the Question 1 results.
# If no files matched, still save the column headers.

if (@($RecentFiles).Count -eq 0) {
    "Name,FullName,LastWriteTime" | Set-Content -Path $CSVPath
}
else {
    $RecentFiles |
    Export-Csv -Path $CSVPath -NoTypeInformation
}

# Verify the CSV file was created.
Write-Output "CSV saved to: $CSVPath"

# Display the CSV headers and records.
Write-Output "CSV Contents:"
Get-Content -Path $CSVPath

# Import the CSV to verify the records.
$CSVResults = @(Import-Csv -Path $CSVPath)
$CSVResults | Format-List

# Show the number of records.
Write-Output "Number of records: $($CSVResults.Count)"

# Findings:
# The CSV preserves file names, paths, and timestamps.
# If no files matched, the CSV still has column headers.
# This makes the results easier to review later.
# However, it does not automatically preserve file
# contents, user activity, or proof of an attack.
# The CSV should be kept separately from the evidence.


# --------------------------------------------------
# Question 3: Investigate a Suspicious URL
# --------------------------------------------------

Write-Output "`nQuestion 3: Suspicious URL Investigation"

# Get-Content reads the URL shortcut as text.
# We are not opening or visiting the website.

$URLPath = "$LabPath\Downloads\suspicious_link.url"

Get-Content -Path $URLPath

# Findings:
# The URL file contains a suspicious login website.
# It includes an email address and a redirect to
# another website with a payload path.
#
# These details could indicate a phishing attempt.
# The file identifies itself as a phishing simulation.
#
# The URL alone does not prove someone visited it
# or that it caused the reported ransomware incident.
# I inspected the link without opening the website.

# --------------------------------------------------
# Question 4: Investigate Temporary Files
# --------------------------------------------------

Write-Output "`nQuestion 4: Temporary File Investigation"

# Get-ChildItem lists the temporary files.
# CreationTime shows when a file was created locally.
# LastWriteTime shows when it was last modified.

$TempPath = "$LabPath\Temps"

# Display file names and timestamps.
Get-ChildItem -Path $TempPath -File |
Select-Object Name, CreationTime, LastWriteTime |
Format-List

# Find files created within the past 48 hours.
Write-Output "`nQuestion 4: Files Created Within 48 Hours"

$RecentTempFiles = Get-ChildItem -Path $TempPath -File |
Where-Object {
    $_.CreationTime -ge (Get-Date).AddHours(-48)
}

$RecentTempFiles |
Select-Object Name, CreationTime, LastWriteTime |
Format-List

# Explain if no files match.
if (-not $RecentTempFiles) {
    Write-Output "No temporary files were created in the last 48 hours."
}

# Findings:
# I found two temporary files:
# payload1.tmp and payload2.tmp.
#
# Both were created locally on November 9, 2026.
# Their last modification dates were October 15, 2025.
#
# Both appeared in the 48-hour creation date search
# when I first examined the files.
#
# The new creation dates may be from copying or
# extracting the files into the lab folder.
#
# Temporary files are common and their presence
# alone does not prove ransomware activity.

# --------------------------------------------------
# Question 5: Compare Insurance Policy Files
# --------------------------------------------------

Write-Output "`nQuestion 5: Policy File Comparison"

# Get-Content reads both policy text files.
# Compare-Object identifies differences between them.
# We use the TXT copies instead of comparing DOCX bytes.

$OriginalPolicy = "$LabPath\Documents\policy.txt"
$BackupPolicy = "$LabPath\Backup\policy_backup.txt"

# Read both documents.
$Current = Get-Content -Path $OriginalPolicy
$Backup = Get-Content -Path $BackupPolicy

# Compare the backup with the current policy.
# <= means the line appears only in the backup.
# => means the line appears only in the current policy.

Compare-Object -ReferenceObject $Backup -DifferenceObject $Current |
Format-List InputObject, SideIndicator

# Findings:
# I compared the current policy with its backup.
#
# The backup is an earlier draft labeled version 0.9.
# Its effective date is October 15, 2025.
#
# The current policy has an effective date
# of October 15, 2026.
#
# The earlier draft lists a coverage limit of $250,000.
# The current policy lists a coverage limit of $500,000.
#
# The current policy also provides more information
# about coverage, claims, and payment authorization.
#
# These differences show that the policy wording changed.
# They do not identify who made the changes
# or prove that the changes were malicious.

# --------------------------------------------------
# Question 6: Investigate Network Connections
# --------------------------------------------------

Write-Output "`nQuestion 6: Network Connection Investigation"

# Import-Csv reads the saved network connection records.
# Get-Member identifies the available column names.
# Format-Table displays the records in a table.

$NetworkPath = "$LabPath\Downloads\NetworkConnections.csv"

# Import the network records.
$Connections = Import-Csv -Path $NetworkPath

# Display the column names.
Write-Output "Network CSV Column Names:"
$Connections |
Get-Member -MemberType NoteProperty |
Select-Object -ExpandProperty Name

# Display all connections.
Write-Output "`nAll Network Connections:"
$Connections | Format-Table -AutoSize

# Filter for setup.exe OR remote port 8443.
# -eq means equals.
# -or means either condition can match.

Write-Output "`nQuestion 6: Filtered Network Connections"

$FilteredConnections = $Connections |
Where-Object {
    $_.ProcessName -eq "setup.exe" -or
    $_.RemotePort -eq "8443"
}

# Display matching process names, IP addresses, and ports.
$FilteredConnections |
Select-Object ProcessName, RemoteAddress, RemotePort |
Format-Table -AutoSize

# Findings:
# I reviewed five network connection records.
#
# The processes included explorer.exe, setup.exe,
# svchost.exe, powershell.exe, and chrome.exe.
#
# The filtered results showed setup.exe connecting
# to 203.0.113.45 using remote port 8443.
#
# Another record showed powershell.exe connecting
# to 198.51.100.22 using remote port 443.
#
# These connections may need further investigation
# because installers and PowerShell can sometimes
# be used during cyberattacks.
#
# The IP addresses are part of the simulated dataset.
# A connection record alone does not prove malware,
# data theft, or that a ransomware attack occurred.

# --------------------------------------------------
# Question 7: Construct a File Timeline
# --------------------------------------------------

Write-Output "`nQuestion 7: File Timeline"

# Get-ChildItem lists the files in the lab folder.
# -Recurse searches all subfolders.
# Sort-Object orders files from oldest to newest.
# Select-Object shows only the path and modification date.
# Format-List prevents long file paths from being cut off.

# Exclude generated reports and our PowerShell script
# so they do not get confused with original evidence.

$Timeline = Get-ChildItem -Path $LabPath -Recurse -File |
Where-Object {
    $_.FullName -notlike "$LabPath\Output\*" -and
    $_.Name -ne "Lab3_Pettine.ps1"
} |
Sort-Object LastWriteTime |
Select-Object FullName, LastWriteTime

# Display the timeline.
$Timeline | Format-List

# Findings:
# I organized the files from earliest to latest
# using their LastWriteTime values.
#
# Two files I would investigate further are
# suspicious_link.url and setup.exe.
#
# suspicious_link.url was last modified on
# October 14, 2025, at 6:44 PM.
# It contains a suspicious login link and redirect.
#
# setup.exe was last modified on
# October 14, 2025, at 6:45 PM.
# A process with the same name also appears in
# the network records from October 14, 2026.
#
# The dates do not establish that these events
# are connected or that either file was executed.
#
# Timestamps help organize the investigation,
# but they cannot identify who changed a file
# or prove that ransomware was involved.
#
# Additional system logs and process activity
# would be needed to investigate further.

# --------------------------------------------------
# End of Questions 1-7
# --------------------------------------------------

Write-Output "`nQuestions 1-7 completed."

# --------------------------------------------------
# Question 8: Investigation Summary
# --------------------------------------------------

# The written investigation summary is saved separately
# in Investigation_Summary.docx.
# It includes two findings, observations, hypotheses,
# a connection to The Midnight Upload, and an
# explanation of why evidence must be preserved.

Write-Output "`nQuestion 8: See Investigation_Summary.docx"

