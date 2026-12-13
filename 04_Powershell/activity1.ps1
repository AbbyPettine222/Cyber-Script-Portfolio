# PowerShell Activity 1
# This activity introduces basic PowerShell commands,
# variables, process filtering, and exporting information.


# --------------------------------------------------
# PART A: SET THE WORKING DIRECTORY
# --------------------------------------------------

# Set-Location changes the current working directory.
# This command is commented out because it is optional.
# Set-Location 04_Powershell


# --------------------------------------------------
# PART B: DISPLAY TEXT AND DATE
# --------------------------------------------------

# Write-Output displays a message in the terminal.
Write-Output "Hello, Powershell!!"

# Get-Date displays the current date and time.
Get-Date


# --------------------------------------------------
# PART C: USE VARIABLES
# --------------------------------------------------

# Variables in PowerShell begin with a dollar sign ($).

# $env:COMPUTERNAME retrieves the computer's name.
# Store the computer name in the $Computer variable.
$Computer = $env:COMPUTERNAME

# Store the current date and time in the $checkedAt variable.
$checkedAt = Get-Date

# Display a message containing both stored values.
Write-Output "checking $computer at $checkedAt"


# --------------------------------------------------
# PART D: FILTER RUNNING PROCESSES
# --------------------------------------------------

# Get-Process retrieves the processes running on the computer.
# The pipe (|) sends results to the next command.
# Where-Object filters the results based on a condition.
# $_ represents the current process being checked.
# -gt means greater than.
# CPU represents the processor time used by a process.
# Select-Object displays only the selected properties.
# ID represents the unique process identifier.

Get-Process | Where-Object {$_.CPU -gt 10} | Select-Object Processname, ID, CPU


# --------------------------------------------------
# PART E: EXPORT PROCESS INFORMATION
# --------------------------------------------------

# Get-Process retrieves all running processes.
# Export-Csv saves the process information into a CSV file.
# -Path specifies where the file will be saved.
# -NoTypeInformation removes unnecessary type information
# from the exported file.

# $PSScriptRoot finds the folder where the script is saved.
Get-Process | Export-Csv -Path "$PSScriptRoot\process.csv" -NoTypeInformation


# --------------------------------------------------
# WHAT I LEARNED
# --------------------------------------------------

# I learned how to display information and store values
# using PowerShell variables.
#
# I also learned how to use pipelines and filters to
# retrieve specific information about running processes.
#
# Exporting information into a CSV file allows me to
# save and review the results later.
#
# These commands are useful in cybersecurity because
# they can help investigators examine system activity
# and document information for further analysis.
