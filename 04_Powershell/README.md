# PowerShell Activities and Lab 3

## Activity 1: Basic PowerShell Commands

In this activity, I practiced using basic PowerShell commands,
variables, and filters.

### Commands I Used

- `Write-Output` - Displays a message.
- `Get-Date` - Shows the current date and time.
- `$` - Is used at the beginning of a variable.
- `Get-Process` - Shows running processes.
- `|` - Sends results to the next command.
- `Where-Object` - Filters results.
- `Select-Object` - Selects specific information.
- `Export-Csv` - Saves information into a CSV file.

### What I Did

- Displayed messages and the current date.
- Stored information in variables.
- Reviewed running processes.
- Filtered processes based on CPU usage.
- Saved process information into a CSV file.

### What I Learned

I learned how to use variables, filter information, and save
my results so I could review them later.

## In-Class Activity 2: Preparing for Lab 3

In this activity, I used PowerShell to organize evidence
files before starting my investigation.

### Commands I Used

- `Set-Location` - Changes the current folder.
- `Get-Location` - Shows the current folder.
- `New-Item` - Creates files or folders.
- `Get-ChildItem` - Lists files and folders.
- `Move-Item` - Moves files to another location.
- `Test-Path` - Checks if a file or folder exists.
- `ForEach-Object` - Repeats a command for each item.
- `.Count` - Counts items.
- `-Recurse` - Searches through subfolders.

### What I Did

- Checked my PowerShell version.
- Created a main folder and six subfolders.
- Organized 12 evidence files.
- Counted the files and folders.
- Checked that files were in the correct locations.
- Opened a CSV file in VS Code.

### What I Learned

I learned how to create folders, move files, and check
where files are saved using PowerShell.

## Lab 3: Cybersecurity Investigation

In this lab, I acted as a cybersecurity investigator and
used PowerShell to review evidence from a possible
ransomware incident.

### Commands I Used

- `Get-Content` - Reads the contents of a file.
- `Import-Csv` - Reads information from a CSV file.
- `Compare-Object` - Finds differences between items.
- `Sort-Object` - Sorts information.
- `Format-Table` - Displays information in a table.
- `Format-List` - Displays information in a list.
- `-eq` - Means equal to.
- `-and` - Requires both conditions to be true.
- `-or` - Requires at least one condition to be true.

### What I Did

- Searched for recently modified files.
- Saved my results into a CSV file.
- Reviewed a suspicious URL without opening it.
- Examined temporary files.
- Compared two insurance policy files.
- Reviewed network connections.
- Created a timeline of file activity.

### What I Learned

I learned how PowerShell can help investigators search
through evidence and look for unusual activity.

I also learned that suspicious files and network connections
do not automatically prove that a cyberattack occurred.
More evidence may be needed before reaching a conclusion.

## Running the Scripts

The evidence files required for these scripts are available
in Blackboard under Module 4, In-Class Activities, in
Lab_Files_PS.zip.

Extract and organize the files before running the scripts.
The Lab 3 script requires the organized evidence in the
Lab3_PowerShell folder on the Desktop, including the text
copies of the insurance policies.

Do not open suspicious links or run suspicious executable
files. The original evidence should not be changed.

## Use of AI Statement

I used ChatGPT during this lab to help me understand the assignment instructions and what each question was asking me to do. I used it for help while writing my PowerShell script, especially when I faced errors or had difficulty understanding why some commands weren't working. ChatGPT assisted me in understanding commands like Get-ChildItem, Where-Object, Export-Csv, and Compare-Object, as well as how to interpret and clarify the results.

I used ChatGPT to help me organize my investigation summary and clarify my explanations. It clarified the distinction between observations and hypotheses and explained why some findings required further exploration.

Even though I relied on AI for help, I executed the PowerShell commands on my own, reviewed the outcomes, and navigated the lab with the files given. I went over the information and ensured my written answers matched what I discovered during the investigation.
